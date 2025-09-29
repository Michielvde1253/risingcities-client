package net.bigpoint.cityrama.model.field.fieldInfoLayer
{
   import as3isolib.display.IsoView;
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import com.greensock.TweenMax;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import mx.collections.ArrayCollection;
   import mx.collections.ArrayList;
   import mx.core.FlexGlobals;
   import mx.managers.ToolTipManager;
   import mx.styles.CSSStyleDeclaration;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.ServerBalanceParameterConstants;
   import net.bigpoint.cityrama.model.common.vo.ImageTextValueVO;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.ProductionDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ResidentialDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ShopDetailViewVo;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyZoneLayerVo;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.ExpansionSaleEventProxy;
   import net.bigpoint.cityrama.model.events.vo.EventQuestVo;
   import net.bigpoint.cityrama.model.field.PlayfieldExpansionsProxy;
   import net.bigpoint.cityrama.model.field.factorys.InfrastructureDecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.DepartmentProfessionalComponentVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerAcademyVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerBoulderVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerCinemaVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerCitySquareVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerConfigPlayfieldItemVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerConstructionVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerDecorationVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerEmergencyVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerExpansionVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerInfrastructureBuildingVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerInfrastructureDecorationVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerPowerPlantVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerProductionVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerResidentialVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerScheduledDropVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerSecurityGradeVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerShopVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerTownHallVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.ModifierValueVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.SecurityStatusComponentVo;
   import net.bigpoint.cityrama.model.field.vo.AcademyFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.model.field.vo.CinemaFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.InfrastructureBuildingFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.PowerplantFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ScheduledDropFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ShopFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.SpecialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.TownHallFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.good.vo.ShopStockGoodVo;
   import net.bigpoint.cityrama.model.improvement.CityImprovementProxy;
   import net.bigpoint.cityrama.model.infrastructure.SecurityMatrixProxy;
   import net.bigpoint.cityrama.model.miniLayer.EmergencyMiniLayerProxy;
   import net.bigpoint.cityrama.model.miniLayer.MiniLayerProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.professionals.ProfessionalProxy;
   import net.bigpoint.cityrama.model.residentialBook.vo.ResidentialNeedVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalSpecializationDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.field.SecurityGradeHeatMapMediator;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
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
   import net.bigpoint.cityrama.view.field.ui.components.factory.InfrastructureDecorationFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FieldInfoLayerProxy extends Proxy
   {
      public static const NAME:String = "FieldInfoLayerProxy";
      
      public static const INFOLAYER_HARVEST_READY:uint = 1;
      
      public static const INFOLAYER_HARVEST_WAIT:uint = 2;
      
      public static const INFOLAYER_UPDATE_READY:uint = 3;
      
      private static const NOTIFICATION_DELAY_FAST:Number = 0.3;
      
      private static const NOTIFICATION_DELAY_SLOW:Number = 0.6;
      
      private static const LIB_PATH:String = "gui_infield_gui_infolayer";
      
      private static const ICON_NEEDS:String = "layer_needs_icon";
      
      private static const ICON_HAPPY:String = "layer_happyness_icon";
      
      private static const ICON_SAD:String = "layer_sad_icon";
      
      private static const ICON_ENERGY:String = "layer_energy_icon";
      
      private static const ICON_COIN:String = "layer_cc_icon";
      
      private static const ICON_PRODUCT:String = "product_icon";
      
      private static const ICON_BIG_ALERT:String = "infolayer_icon_attention";
      
      private static const ICON_BIG_INFO:String = "infolayer_icon_info";
      
      private static const ICON_BIG_UPGRADE:String = "infolayer_icon_upgrade";
      
      private static const ICON_BIG_EMERGENCY:String = "infolayer_icon_emergency";
      
      private static const ICON_BIG_X:String = "infolayer_icon_demolish";
      
      private static const ICON_BONUSDAY:String = "infolayer_icon_bonusDay";
      
      private static const ICON_LOCKED:String = "levellocked";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "FieldInfoLayerProxy";
         if(_loc2_ || FieldInfoLayerProxy)
         {
            INFOLAYER_HARVEST_READY = 1;
            if(!_loc1_)
            {
               INFOLAYER_HARVEST_WAIT = 2;
               if(_loc2_)
               {
                  INFOLAYER_UPDATE_READY = 3;
                  if(_loc2_ || _loc1_)
                  {
                     NOTIFICATION_DELAY_FAST = 0.3;
                     if(!_loc1_)
                     {
                        NOTIFICATION_DELAY_SLOW = 0.6;
                        if(!_loc1_)
                        {
                           LIB_PATH = "gui_infield_gui_infolayer";
                           if(_loc2_)
                           {
                           }
                           §§goto(addr108);
                        }
                     }
                     addr78:
                     ICON_NEEDS = "layer_needs_icon";
                     if(_loc1_ && _loc1_)
                     {
                     }
                  }
                  ICON_HAPPY = "layer_happyness_icon";
                  if(_loc2_ || _loc1_)
                  {
                     ICON_SAD = "layer_sad_icon";
                     if(_loc2_)
                     {
                        ICON_ENERGY = "layer_energy_icon";
                        if(_loc1_)
                        {
                        }
                     }
                     §§goto(addr108);
                  }
                  §§goto(addr118);
               }
               addr150:
               ICON_BONUSDAY = "infolayer_icon_bonusDay";
               if(_loc2_)
               {
                  §§goto(addr155);
               }
               addr108:
               ICON_COIN = "layer_cc_icon";
               if(_loc2_)
               {
                  ICON_PRODUCT = "product_icon";
                  if(!_loc1_)
                  {
                     addr118:
                     ICON_BIG_ALERT = "infolayer_icon_attention";
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§goto(addr140);
            }
         }
         ICON_BIG_INFO = "infolayer_icon_info";
         if(!_loc1_)
         {
            ICON_BIG_UPGRADE = "infolayer_icon_upgrade";
            if(!_loc1_)
            {
               addr140:
               ICON_BIG_EMERGENCY = "infolayer_icon_emergency";
               if(!_loc1_)
               {
                  ICON_BIG_X = "infolayer_icon_demolish";
                  if(_loc1_)
                  {
                  }
                  addr155:
                  ICON_LOCKED = "levellocked";
               }
               return;
            }
         }
         §§goto(addr150);
      }
      
      private static const LIB_ICON_PATH:String = "gui_resources_icons";
      
      if(!(_loc1_ && FieldInfoLayerProxy))
      {
         §§goto(addr78);
      }
      §§goto(addr108);
      
      private var _locaTextDict:Dictionary;
      
      private var _colorGreen:uint;
      
      private var _colorRed:uint;
      
      private var _colorText:uint;
      
      private var _colorOutComeText:uint;
      
      private var _timerProxy:TimerProxy;
      
      private var _globalBalanceProxy:GlobalBalanceProxy;
      
      private var _expansionProxy:PlayfieldExpansionsProxy;
      
      private var _eventProxy:EventProxy;
      
      private var _professionalProxy:ProfessionalProxy;
      
      private var _configProxy:GameConfigProxy;
      
      private var _featureProxy:FeatureProxy;
      
      private var _mainLayerProxy:MainLayerProxy;
      
      private var _securityMatrixProxy:SecurityMatrixProxy;
      
      private var _emergencyLayerProxy:EmergencyLayerProxy;
      
      private var _expansionSaleProxy:ExpansionSaleEventProxy;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      private var _hmMed:SecurityGradeHeatMapMediator;
      
      private var _isoView:IsoView;
      
      private var _interactiveObject:IInteraction;
      
      public function FieldInfoLayerProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            super(param1,param2);
            if(_loc4_ || Boolean(param1))
            {
               ToolTipManager.scrubDelay = 0.1;
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr52);
         }
         ToolTipManager.showDelay = 0.1;
         addr52:
      }
      
      private static function fillUpInfrastructureDecorationVo(param1:InfrastructureDecorationFieldObjectVo) : FieldInfoLayerInfrastructureDecorationVo
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:String = null;
         var _loc2_:FieldInfoLayerInfrastructureDecorationVo = new FieldInfoLayerInfrastructureDecorationVo();
         if(!_loc8_)
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(_loc8_ && Boolean(param1))
            {
            }
            §§goto(addr42);
         }
         _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
         if(!_loc8_)
         {
            _loc2_.headerText = getBuildingName(param1);
         }
         addr42:
         var _loc3_:ArrayCollection = new ArrayCollection();
         for each(_loc4_ in param1.department)
         {
            if(!(_loc8_ && Boolean(param1)))
            {
               _loc3_.addItem(_loc4_);
            }
         }
         if(!_loc8_)
         {
            _loc2_.departmentList = _loc3_;
            if(_loc8_ && Boolean(_loc2_))
            {
            }
            §§goto(addr111);
         }
         _loc2_.modifierValueVo = new ModifierValueVo(getEnergyValue(param1),getMoodValue(param1));
         if(_loc7_)
         {
            §§goto(addr111);
         }
         addr111:
         _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.device.info");
         return _loc2_;
      }
      
      private static function getSecurityVector(param1:EmergencyZoneLayerVo) : Vector.<SecurityStatusComponentVo>
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Vector.<SecurityStatusComponentVo> = new Vector.<SecurityStatusComponentVo>();
         var _loc3_:Object = {};
         if(_loc4_)
         {
            _loc3_.checks = true;
            if(_loc4_)
            {
               §§push(param1.fireGrade);
               if(!_loc5_)
               {
                  §§push(-1);
                  if(_loc4_ || Boolean(_loc3_))
                  {
                     if(§§pop() != §§pop())
                     {
                        if(!_loc5_)
                        {
                           _loc3_.dept = ServerTagConstants.FIRE_DEPARTMENT;
                           if(_loc4_)
                           {
                              _loc3_.req = param1.fireRequiredGrade;
                              addr118:
                              if(_loc4_)
                              {
                                 _loc3_.grade = param1.fireGrade;
                                 if(_loc4_)
                                 {
                                 }
                                 addr131:
                                 §§push(param1.hospitalGrade);
                                 §§push(-1);
                              }
                              _loc3_.grade = param1.policeGrade;
                              if(_loc4_)
                              {
                              }
                              §§goto(addr172);
                           }
                           §§goto(addr124);
                        }
                        _loc2_.push(new SecurityStatusComponentVo(_loc3_));
                        if(_loc5_)
                        {
                        }
                        §§goto(addr124);
                     }
                     §§push(param1.policeGrade);
                     if(_loc5_ && FieldInfoLayerProxy)
                     {
                     }
                     §§goto(addr131);
                  }
                  §§goto(addr134);
               }
               §§push(-1);
               if(_loc4_ || FieldInfoLayerProxy)
               {
                  if(§§pop() != §§pop())
                  {
                     if(_loc5_ && Boolean(_loc3_))
                     {
                     }
                  }
                  §§goto(addr131);
               }
               addr134:
               if(§§pop() != §§pop())
               {
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     addr124:
                     _loc2_.push(new SecurityStatusComponentVo(_loc3_));
                     if(!_loc5_)
                     {
                        §§goto(addr131);
                     }
                     _loc3_.dept = ServerTagConstants.HOSPITAL;
                     if(_loc4_)
                     {
                        addr155:
                        _loc3_.req = param1.hospitalRequiredGrade;
                        if(_loc4_)
                        {
                           _loc3_.grade = param1.hospitalGrade;
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§goto(addr172);
                           }
                        }
                     }
                     §§goto(addr172);
                  }
                  §§goto(addr155);
               }
               addr172:
               _loc2_.push(new SecurityStatusComponentVo(_loc3_));
               return _loc2_;
            }
            addr107:
            _loc3_.req = param1.policeRequiredGrade;
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§goto(addr118);
            }
            §§goto(addr124);
         }
         _loc3_.dept = ServerTagConstants.POLICE_DEPARTMENT;
         if(_loc4_)
         {
            §§goto(addr107);
         }
         §§goto(addr155);
      }
      
      private static function fillUpDecoVo(param1:DecorationFieldObjectVo) : FieldInfoLayerDecorationVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FieldInfoLayerDecorationVo = new FieldInfoLayerDecorationVo();
         if(_loc3_)
         {
            _loc2_.preHeaderText = "";
            if(!(_loc4_ && _loc3_))
            {
               _loc2_.headerText = getBuildingName(param1);
               if(_loc3_ || Boolean(param1))
               {
               }
               §§goto(addr80);
            }
         }
         _loc2_.icon_dynaLibName = LIB_PATH;
         if(!(_loc4_ && Boolean(param1)))
         {
            _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
            if(!_loc4_)
            {
               _loc2_.modifierValueVo = new ModifierValueVo(getEnergyValue(param1),getMoodValue(param1));
            }
         }
         addr80:
         return _loc2_;
      }
      
      private static function getBuildingName(param1:BillboardObjectVo) : String
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = "rcl.playfielditems.name";
         if(_loc3_ || _loc3_)
         {
            §§push(LocaUtils);
            §§push(_loc2_);
            §§push(_loc2_ + ".");
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(§§pop() + param1.configPlayfieldItemVo.localeId);
            }
            §§push(§§pop().getString(§§pop(),§§pop()));
            if(_loc3_ || _loc3_)
            {
               §§push(§§pop());
               if(!_loc4_)
               {
                  _loc2_ = §§pop();
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr125);
                  }
                  addr107:
                  §§push("locaID ");
                  if(!_loc4_)
                  {
                     §§push(§§pop() + param1.configPlayfieldItemVo.localeId);
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() + " unknown");
                     }
                  }
                  _loc2_ = §§pop();
               }
               §§push(!§§pop());
               if(!_loc4_)
               {
                  if(!§§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
                  addr92:
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr107);
                     }
                  }
               }
               §§pop();
               if(_loc3_ || Boolean(_loc2_))
               {
                  §§push(_loc2_);
                  if(_loc4_)
                  {
                  }
                  §§goto(addr125);
               }
            }
            §§goto(addr92);
            §§push(§§pop() == "");
         }
         addr125:
         _loc2_;
         return §§pop();
      }
      
      private static function getBuildingNameByConfig(param1:ConfigPlayfieldItemDTO) : String
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = "rcl.playfielditems.name";
         if(_loc3_ || _loc3_)
         {
            §§push(LocaUtils);
            §§push(_loc2_);
            §§push(_loc2_ + ".");
            if(_loc3_)
            {
               §§push(§§pop() + param1.localeId);
            }
            §§push(§§pop().getString(§§pop(),§§pop()));
            if(!_loc4_)
            {
               §§push(§§pop());
               if(!_loc4_)
               {
                  _loc2_ = §§pop();
                  if(_loc3_)
                  {
                     §§push(_loc2_);
                     if(_loc4_)
                     {
                     }
                  }
                  addr71:
                  §§push(_loc2_);
                  if(_loc4_)
                  {
                  }
                  §§goto(addr108);
               }
               §§push(!§§pop());
               if(!_loc4_)
               {
                  if(!§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  addr76:
                  if(§§pop())
                  {
                     if(_loc4_ && Boolean(param1))
                     {
                     }
                  }
                  addr107:
                  addr108:
                  return §§pop();
                  §§push(_loc2_);
               }
               §§pop();
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr71);
               }
               §§goto(addr107);
            }
            §§goto(addr76);
            §§push(§§pop() == "");
         }
         §§push("locaID ");
         if(_loc3_ || _loc3_)
         {
            §§push(§§pop() + param1.localeId);
            if(!_loc4_)
            {
               §§push(§§pop() + " unknown");
            }
         }
         _loc2_ = §§pop();
         §§goto(addr76);
      }
      
      public static function getPhaseOutputCurrency(param1:BillboardObjectVo, param2:String) : Number
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc4_:PhaseDTO = null;
         var _loc5_:ConfigOutputDTO = null;
         var _loc3_:* = 0;
         for each(_loc4_ in param1.activePhases)
         {
            if(_loc4_.config.phaseType == param2)
            {
               if(_loc10_)
               {
                  var _loc8_:int = 0;
                  if(_loc10_)
                  {
                     for each(_loc5_ in _loc4_.config.listEntryOutputs)
                     {
                        if(_loc5_.resourceConfig)
                        {
                           if(!(_loc11_ && Boolean(_loc3_)))
                           {
                              §§push(_loc5_.outputAmount);
                              if(!_loc11_)
                              {
                                 §§push(§§pop());
                              }
                              _loc3_ = §§pop();
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc3_;
      }
      
      private static function getResidentialIconValueList(param1:ResidentialDetailViewVo) : ArrayList
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ArrayList = new ArrayList();
         if(!_loc4_)
         {
            _loc2_.addItem(param1.rentalIncomeVo);
            if(!_loc4_)
            {
               _loc2_.addItem(param1.needIncomeVo);
            }
         }
         return _loc2_;
      }
      
      private static function getProductionIconValueList(param1:ProductionDetailViewVo) : ArrayList
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ArrayList = new ArrayList();
         if(_loc4_)
         {
            if(param1.productionOptions[param1.currentProductionIndex].productionIncome.maxAmount > 0)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         _loc2_.addItem(param1.productionOptions[param1.currentProductionIndex].productionIncome);
         addr51:
         return _loc2_;
      }
      
      private static function getEnergyValue(param1:BillboardObjectVo) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigOutputDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1.configPlayfieldItemVo.globalBuffs;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc5_)
               {
                  continue;
               }
               §§push(_loc2_.resourceConfig);
               if(!_loc5_)
               {
                  §§push(§§pop().type);
                  if(!_loc5_)
                  {
                     §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                     if(_loc6_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc6_)
                           {
                              §§push(_loc2_.outputAmount);
                              if(!_loc5_)
                              {
                                 return §§pop();
                              }
                              addr80:
                              return §§pop() * -1;
                           }
                           break;
                        }
                        §§push(_loc2_.resourceConfig);
                     }
                     addr73:
                     if(§§pop() == §§pop())
                     {
                        if(!_loc5_)
                        {
                           break;
                        }
                     }
                     continue;
                  }
                  addr71:
                  §§goto(addr73);
                  §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
               }
               §§goto(addr71);
               §§push(§§pop().type);
            }
            return 0;
         }
         §§push(_loc2_.outputAmount);
         if(_loc5_)
         {
         }
         §§goto(addr80);
      }
      
      private static function getMoodValue(param1:BillboardObjectVo) : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigOutputDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1.configPlayfieldItemVo.globalBuffs;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc5_)
               {
                  addr68:
                  §§push(_loc2_.resourceConfig);
                  if(_loc6_)
                  {
                     §§push(§§pop().type);
                     if(_loc6_ || FieldInfoLayerProxy)
                     {
                        §§push(ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                        if(_loc6_)
                        {
                           if(§§pop() == §§pop())
                           {
                              if(!_loc5_)
                              {
                                 §§push(_loc2_.outputAmount);
                                 if(_loc6_)
                                 {
                                    return §§pop();
                                 }
                                 addr95:
                                 return §§pop() * -1;
                              }
                           }
                        }
                        addr71:
                        if(§§pop() == §§pop())
                        {
                           if(_loc6_ || FieldInfoLayerProxy)
                           {
                              break;
                           }
                        }
                        continue;
                     }
                     addr69:
                     §§goto(addr71);
                     §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                  }
                  §§goto(addr69);
                  §§push(§§pop().type);
               }
               §§goto(addr68);
               §§push(_loc2_.resourceConfig);
            }
            return 0;
         }
         §§push(_loc2_.outputAmount);
         if(_loc5_ && Boolean(_loc3_))
         {
         }
         §§goto(addr95);
      }
      
      public static function getPhaseOutputGoods(param1:BillboardObjectVo, param2:String) : Number
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc4_:PhaseDTO = null;
         var _loc5_:ConfigOutputDTO = null;
         var _loc3_:* = 0;
         for each(_loc4_ in param1.activePhases)
         {
            if(_loc4_.config.phaseType == param2)
            {
               if(!_loc10_)
               {
                  var _loc8_:int = 0;
                  if(_loc11_)
                  {
                     for each(_loc5_ in _loc4_.config.listEntryOutputs)
                     {
                        if(_loc5_.goodConfig)
                        {
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              if(_loc5_.type != ServerOutputConstants.GOOD)
                              {
                                 continue;
                              }
                              if(!(_loc11_ || Boolean(param1)))
                              {
                                 continue;
                              }
                           }
                           §§push(_loc5_.outputAmount);
                           if(_loc11_ || FieldInfoLayerProxy)
                           {
                              §§push(§§pop());
                           }
                           _loc3_ = §§pop();
                        }
                     }
                  }
               }
            }
         }
         return _loc3_;
      }
      
      private static function mockData(param1:int) : ResidentialNeedVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§findproperty(ResidentialNeedVo));
         §§push("gui_popups_smallGoodIcons");
         §§push("small_");
         if(_loc4_ || _loc3_)
         {
            §§push(§§pop() + param1);
         }
         return new §§pop().ResidentialNeedVo(§§pop(),§§pop(),true,true,1);
      }
      
      override public function onRegister() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:CSSStyleDeclaration = FlexGlobals.topLevelApplication.styleManager.getStyleDeclaration(".newValueColorFormats");
         if(!_loc3_)
         {
            this._colorGreen = _loc1_.getStyle("grasgreen");
            if(!_loc3_)
            {
               this._colorRed = _loc1_.getStyle("deepred");
               if(!(_loc3_ && _loc2_))
               {
                  this._colorText = _loc1_.getStyle("silvergray");
                  if(_loc3_)
                  {
                  }
                  addr158:
                  this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
                  if(_loc2_)
                  {
                     this._globalBalanceProxy = facade.retrieveProxy(GlobalBalanceProxy.NAME) as GlobalBalanceProxy;
                     if(_loc2_)
                     {
                        addr178:
                        this._mainLayerProxy = facade.retrieveProxy(MainLayerProxy.NAME) as MainLayerProxy;
                        if(!_loc3_)
                        {
                           addr188:
                           this._emergencyLayerProxy = facade.retrieveProxy(EmergencyLayerProxy.NAME) as EmergencyLayerProxy;
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              this._expansionProxy = facade.retrieveProxy(PlayfieldExpansionsProxy.NAME) as PlayfieldExpansionsProxy;
                              if(_loc2_)
                              {
                              }
                           }
                           addr285:
                           this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                           §§goto(addr293);
                        }
                        addr248:
                        this._featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr270);
                        }
                        §§goto(addr285);
                     }
                     addr223:
                     this._professionalProxy = facade.retrieveProxy(ProfessionalProxy.NAME) as ProfessionalProxy;
                     if(!(_loc3_ && _loc2_))
                     {
                        addr238:
                        this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                        if(!_loc3_)
                        {
                           §§goto(addr248);
                        }
                     }
                     §§goto(addr285);
                  }
               }
               §§goto(addr96);
            }
            this._colorOutComeText = _loc1_.getStyle("slateblue");
            if(!_loc3_)
            {
               this._locaTextDict = new Dictionary();
               if(!(_loc3_ && _loc2_))
               {
                  this._locaTextDict[ICON_HAPPY] = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.happyness");
                  if(!_loc3_)
                  {
                     this._locaTextDict[ICON_SAD] = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.happyness");
                     if(_loc2_)
                     {
                        this._locaTextDict[ICON_COIN] = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.yield");
                        if(!_loc3_)
                        {
                           addr96:
                           this._locaTextDict[ICON_ENERGY] = LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.energy");
                           if(_loc2_)
                           {
                              this._locaTextDict[ICON_PRODUCT] = LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.units");
                              if(!(_loc3_ && _loc3_))
                              {
                                 this._locaTextDict[ICON_NEEDS] = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.needs.small");
                                 if(_loc2_ || Boolean(this))
                                 {
                                    this._securityMatrixProxy = facade.retrieveProxy(SecurityMatrixProxy.NAME) as SecurityMatrixProxy;
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§goto(addr158);
                                    }
                                    §§goto(addr188);
                                 }
                                 §§goto(addr238);
                              }
                              §§goto(addr178);
                           }
                           §§goto(addr270);
                        }
                        §§goto(addr158);
                     }
                     addr270:
                     this._expansionSaleProxy = facade.retrieveProxy(ExpansionSaleEventProxy.NAME) as ExpansionSaleEventProxy;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr293:
                     return;
                  }
                  §§goto(addr238);
               }
               §§goto(addr188);
            }
         }
         this._eventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         if(!_loc3_)
         {
            §§goto(addr223);
         }
         §§goto(addr188);
      }
      
      public function set interactiveObject(param1:IInteraction) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            TweenMax.killDelayedCallsTo(this.timeOutHandler);
         }
         §§push(NOTIFICATION_DELAY_FAST);
         if(_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!_loc3_)
         {
            if(!OptionsGlobalVariables.getInstance().fasterNotification)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(NOTIFICATION_DELAY_SLOW);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(§§pop());
                  }
                  _loc2_ = §§pop();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            if(param1)
            {
               if(_loc3_)
               {
               }
               addr85:
            }
            else
            {
               sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_HIDE);
            }
            §§goto(addr90);
         }
         this._interactiveObject = param1;
         if(_loc4_)
         {
            TweenMax.delayedCall(_loc2_,this.timeOutHandler);
            if(_loc4_ || _loc2_)
            {
            }
            addr90:
            return;
         }
         §§goto(addr85);
      }
      
      private function timeOutHandler() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BillboardObject = null;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§push(this._interactiveObject);
            if(_loc2_)
            {
               if(§§pop() is BillboardObject)
               {
               }
               §§goto(addr727);
            }
            addr32:
            _loc1_ = §§pop() as BillboardObject;
            if(!_loc3_)
            {
               §§push(this.heatmapMediator.currentViewedType);
               if(!_loc3_)
               {
                  if(§§pop() == "")
                  {
                     if(_loc2_)
                     {
                        §§push(_loc1_.billboardObjectVo);
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(§§pop().hasEmergency());
                           if(_loc2_)
                           {
                              if(!§§pop())
                              {
                                 if(_loc2_)
                                 {
                                 }
                                 addr422:
                                 sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_INFRASTRUCTURE_BUILDING,this._interactiveObject);
                                 if(_loc2_)
                                 {
                                    §§goto(addr430);
                                 }
                                 else
                                 {
                                    §§goto(addr566);
                                 }
                              }
                              else
                              {
                                 §§push((this._interactiveObject as BillboardObject).billboardObjectVo);
                              }
                              addr632:
                              §§push(§§pop());
                              if(!(_loc3_ && _loc3_))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr660);
                                 }
                                 addr651:
                                 §§push(§§pop());
                              }
                              if(!§§pop())
                              {
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§goto(addr660);
                                 }
                                 §§goto(addr712);
                              }
                              §§goto(addr678);
                           }
                           addr545:
                           if(§§pop())
                           {
                              if(_loc2_ || _loc3_)
                              {
                                 sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_SCHEDULED_DROP,this._interactiveObject);
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    addr566:
                                    return;
                                 }
                              }
                              else
                              {
                                 addr627:
                                 §§push(_loc1_ is ShopFieldObject);
                                 if(_loc2_)
                                 {
                                    §§goto(addr632);
                                 }
                                 §§goto(addr678);
                              }
                              §§goto(addr727);
                           }
                           addr602:
                           addr727:
                           return;
                           addr569:
                        }
                        §§push(§§pop().emergencyInProgress);
                        if(_loc2_)
                        {
                           addr578:
                           if(!§§pop())
                           {
                              if(!(_loc3_ && _loc3_))
                              {
                                 addr586:
                                 sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EMERGENCY,this._interactiveObject);
                                 if(_loc2_)
                                 {
                                    §§goto(addr594);
                                 }
                                 else
                                 {
                                    §§goto(addr712);
                                 }
                              }
                              else
                              {
                                 addr646:
                                 §§push(_loc1_ is ProductionFieldObject);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr651);
                                 }
                              }
                              §§goto(addr712);
                           }
                           else
                           {
                              §§goto(addr602);
                           }
                        }
                        else
                        {
                           §§goto(addr632);
                        }
                        §§goto(addr632);
                     }
                     §§push(_loc1_ is ResidentialFieldObject);
                     if(!(_loc3_ && _loc2_))
                     {
                        if(§§pop())
                        {
                           if(_loc2_ || Boolean(_loc1_))
                           {
                              sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_RESIDENTIAL,this._interactiveObject);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 return;
                              }
                              §§goto(addr219);
                           }
                           else
                           {
                              §§goto(addr712);
                           }
                        }
                        else
                        {
                           §§push(_loc1_ is ProductionFieldObject);
                           if(!(_loc3_ && _loc2_))
                           {
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_PRODUCTION,this._interactiveObject);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 return;
                              }
                              §§push(_loc1_ is InfrastructureDecorationFieldObject);
                              if(_loc2_ || Boolean(_loc1_))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc2_ || Boolean(_loc1_))
                                    {
                                       sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_INFRASTRUCTURE_DECORATION,this._interactiveObject);
                                       if(_loc2_)
                                       {
                                          return;
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr185);
                                    }
                                 }
                                 else
                                 {
                                    §§push(_loc1_ is DecorationFieldObject);
                                    if(_loc2_ || _loc3_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!_loc3_)
                                          {
                                             sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_DECORATION,this._interactiveObject);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                addr185:
                                                return;
                                             }
                                             addr293:
                                             sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_BOULDER,this._interactiveObject);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                return;
                                             }
                                             addr332:
                                             §§push((_loc1_ as CitySquareFieldObject).citySquareFieldObjectVo.currentEventState);
                                          }
                                          else
                                          {
                                             addr235:
                                             sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EXPANSION,this._interactiveObject);
                                             if(!(_loc3_ && Boolean(_loc1_)))
                                             {
                                                return;
                                             }
                                             §§goto(addr586);
                                          }
                                       }
                                       else
                                       {
                                          §§push(_loc1_ is PowerplantFieldObject);
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc2_ || _loc3_)
                                                {
                                                   sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_POWERPLANT,this._interactiveObject);
                                                   if(!(_loc3_ && _loc3_))
                                                   {
                                                      addr219:
                                                      return;
                                                   }
                                                   §§goto(addr586);
                                                }
                                                §§goto(addr594);
                                             }
                                             else
                                             {
                                                §§push(_loc1_ is ExpansionFieldObject);
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!_loc3_)
                                                      {
                                                         §§goto(addr235);
                                                      }
                                                      §§goto(addr586);
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc1_ is ShopFieldObject);
                                                      if(!_loc3_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_NEEDSHOP,this._interactiveObject);
                                                               if(!_loc3_)
                                                               {
                                                                  return;
                                                               }
                                                            }
                                                            §§goto(addr569);
                                                         }
                                                         §§push(_loc1_ is BoulderFieldObject);
                                                         if(!_loc3_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(!(_loc3_ && Boolean(this)))
                                                               {
                                                                  §§goto(addr293);
                                                               }
                                                               else
                                                               {
                                                                  addr514:
                                                                  sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_CINEMA,this._interactiveObject);
                                                                  if(!(_loc2_ || Boolean(this)))
                                                                  {
                                                                     addr660:
                                                                     §§pop();
                                                                     if(_loc2_ || Boolean(this))
                                                                     {
                                                                        addr712:
                                                                        §§push(_loc1_ is PowerplantFieldObject);
                                                                        if(_loc2_ || _loc2_)
                                                                        {
                                                                           addr678:
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc2_ || _loc2_)
                                                                              {
                                                                                 addr686:
                                                                                 sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_SECURITY_GRADE,this._interactiveObject);
                                                                                 if(_loc3_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              §§goto(addr694);
                                                                           }
                                                                           §§push(_loc1_ is ExpansionFieldObject);
                                                                        }
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc2_ || Boolean(this))
                                                                           {
                                                                           }
                                                                           §§goto(addr726);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr727);
                                                                        }
                                                                     }
                                                                     sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EXPANSION,this._interactiveObject);
                                                                     §§goto(addr726);
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(_loc1_ is CitySquareFieldObject);
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc2_ || Boolean(_loc1_))
                                                                     {
                                                                        §§goto(addr332);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr404:
                                                                        §§push(_loc1_ is InfrastructureBuildingFieldObject);
                                                                        if(_loc2_ || _loc2_)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc2_ || _loc3_)
                                                                              {
                                                                                 §§goto(addr422);
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(_loc1_ is AcademyFieldObject);
                                                                              if(_loc2_)
                                                                              {
                                                                                 if(§§pop())
                                                                                 {
                                                                                    if(_loc3_)
                                                                                    {
                                                                                       addr594:
                                                                                       return;
                                                                                    }
                                                                                    addr441:
                                                                                    sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_ACADEMY,this._interactiveObject);
                                                                                    if(_loc2_ || Boolean(this))
                                                                                    {
                                                                                       return;
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(_loc1_ is MysteryBuildingFieldObject);
                                                                                    if(_loc3_ && _loc3_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr535);
                                                                              }
                                                                           }
                                                                           §§goto(addr678);
                                                                        }
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(_loc1_ is TownHallFieldObject);
                                                                     if(_loc3_)
                                                                     {
                                                                     }
                                                                  }
                                                                  §§goto(addr545);
                                                               }
                                                            }
                                                            §§goto(addr726);
                                                         }
                                                      }
                                                   }
                                                }
                                                §§goto(addr545);
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc3_)
                                             {
                                                sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_TOWNHALL,this._interactiveObject);
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   return;
                                                }
                                                §§goto(addr660);
                                             }
                                             else
                                             {
                                                §§goto(addr441);
                                             }
                                             §§goto(addr726);
                                          }
                                          else
                                          {
                                             §§goto(addr404);
                                          }
                                       }
                                    }
                                    §§goto(addr506);
                                 }
                                 §§goto(addr430);
                              }
                              §§goto(addr578);
                              return;
                           }
                           if(§§pop())
                           {
                              if(_loc2_ || _loc2_)
                              {
                              }
                              §§goto(addr678);
                           }
                           else
                           {
                              §§push(_loc1_ is CinemaFieldObject);
                              if(!(_loc3_ && _loc2_))
                              {
                                 addr506:
                                 if(§§pop())
                                 {
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§goto(addr514);
                                    }
                                    addr726:
                                    return;
                                 }
                                 addr535:
                                 §§push(_loc1_ is ScheduledDropFieldObject);
                                 if(_loc3_ && _loc3_)
                                 {
                                    addr624:
                                    §§pop();
                                    if(!_loc3_)
                                    {
                                       §§goto(addr627);
                                    }
                                 }
                                 addr694:
                                 return;
                              }
                              §§goto(addr632);
                           }
                        }
                        §§goto(addr678);
                     }
                     §§goto(addr712);
                  }
                  else
                  {
                     §§push(_loc1_ is ResidentialFieldObject);
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§push(§§pop());
                        if(_loc2_)
                        {
                           if(!§§pop())
                           {
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§goto(addr624);
                              }
                              §§goto(addr678);
                           }
                        }
                        §§goto(addr632);
                     }
                  }
                  §§pop();
                  if(_loc2_)
                  {
                     §§goto(addr646);
                  }
                  §§goto(addr686);
               }
               if(§§pop() != CitySquareFieldObjectVo.FINISHED)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_EVENT_SQUARE,this._interactiveObject);
                     if(!(_loc2_ || _loc3_))
                     {
                        addr430:
                        return;
                     }
                  }
               }
               return;
            }
            sendNotification(ApplicationNotificationConstants.FIELD_INFOLAYER_SHOW_MYSTERYBUILDING,this._interactiveObject);
            if(!(_loc3_ && _loc2_))
            {
               return;
            }
            §§goto(addr646);
         }
         §§goto(addr32);
         §§push(this._interactiveObject);
      }
      
      public function getVoForView(param1:BillboardObjectVo, param2:BillboardObject = null) : Object
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.heatmapMediator.currentViewedType == "")
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(Boolean(param1));
                  if(_loc4_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(_loc4_ || Boolean(param2))
                     {
                        if(§§pop())
                        {
                           if(_loc4_ || Boolean(param2))
                           {
                              §§pop();
                              if(!_loc3_)
                              {
                                 §§push(param1.hasEmergency());
                                 if(_loc4_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc4_ || Boolean(this))
                                    {
                                    }
                                    addr119:
                                    if(§§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          return this.fillUpConstructionVo(param1,param2);
                                       }
                                       addr550:
                                       addr490:
                                    }
                                    else
                                    {
                                       addr129:
                                       §§push(param1 is InfrastructureBuildingFieldObjectVo);
                                       if(!_loc3_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc4_ || _loc3_)
                                             {
                                                return this.fillUpInfrastructureBuildingVo(param1 as InfrastructureBuildingFieldObjectVo);
                                             }
                                             addr649:
                                             §§push(param1 is ExpansionFieldObjectVo);
                                          }
                                          else
                                          {
                                             §§push(param1 is InfrastructureDecorationFieldObjectVo);
                                             if(_loc4_ || Boolean(this))
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc3_)
                                                   {
                                                      addr448:
                                                      §§push(param1 is CinemaFieldObjectVo);
                                                      if(_loc4_)
                                                      {
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(param1 is ResidentialFieldObjectVo);
                                                   if(!(_loc3_ && Boolean(param2)))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(_loc4_ || Boolean(param1))
                                                         {
                                                            return this.fillUpResidentialVo(param1 as ResidentialFieldObjectVo);
                                                         }
                                                         addr519:
                                                         §§push(param1.hasEmergency());
                                                         if(_loc4_ || Boolean(param1))
                                                         {
                                                            addr528:
                                                            §§push(§§pop());
                                                            if(!(_loc3_ && Boolean(param1)))
                                                            {
                                                               addr536:
                                                               if(§§pop())
                                                               {
                                                                  if(!_loc3_)
                                                                  {
                                                                     §§goto(addr539);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr599:
                                                                     §§push(param1 is ProductionFieldObjectVo);
                                                                     if(_loc4_ || _loc3_)
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr550);
                                                               }
                                                            }
                                                            §§push(§§pop());
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(param1 is ProductionFieldObjectVo);
                                                         if(!_loc3_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc4_ || _loc3_)
                                                               {
                                                                  §§goto(addr210);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr448);
                                                               }
                                                            }
                                                            §§goto(addr528);
                                                         }
                                                         addr500:
                                                         §§push(§§pop());
                                                         if(_loc4_ || Boolean(this))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc4_ || Boolean(param1))
                                                               {
                                                               }
                                                               addr591:
                                                               §§pop();
                                                               if(_loc4_ || Boolean(param2))
                                                               {
                                                                  §§goto(addr599);
                                                               }
                                                               §§goto(addr665);
                                                            }
                                                            §§goto(addr536);
                                                         }
                                                      }
                                                   }
                                                }
                                             }
                                             addr311:
                                             if(§§pop())
                                             {
                                                if(_loc4_)
                                                {
                                                   return this.fillUpBoulderVo(param1 as BoulderObjectVo);
                                                }
                                                §§goto(addr448);
                                             }
                                             else
                                             {
                                                §§push(param1 is ExpansionFieldObjectVo);
                                                if(!_loc3_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!_loc3_)
                                                      {
                                                         §§push(this.fillUpExpansionVo(param1 as ExpansionFieldObjectVo));
                                                         if(!(_loc3_ && Boolean(param1)))
                                                         {
                                                            return §§pop();
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr519);
                                                      }
                                                      §§goto(addr665);
                                                   }
                                                   §§goto(addr550);
                                                }
                                             }
                                          }
                                          addr652:
                                          if(§§pop())
                                          {
                                             if(_loc4_ || Boolean(this))
                                             {
                                                addr665:
                                                return this.fillUpExpansionVo(param1 as ExpansionFieldObjectVo);
                                             }
                                          }
                                       }
                                       §§pop();
                                       if(!_loc3_)
                                       {
                                          §§goto(addr519);
                                       }
                                       else
                                       {
                                          addr580:
                                          §§push(param1 is ShopFieldObjectVo);
                                          if(!_loc3_)
                                          {
                                             addr585:
                                             §§push(§§pop());
                                             if(_loc4_)
                                             {
                                                addr588:
                                                if(!§§pop())
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§goto(addr591);
                                                   }
                                                   addr626:
                                                   if(§§pop())
                                                   {
                                                      if(_loc4_ || Boolean(param1))
                                                      {
                                                         return this.fillUpSecurityGradeVo(param1 as BillboardObjectVo);
                                                         addr634:
                                                      }
                                                   }
                                                   §§goto(addr649);
                                                }
                                                §§goto(addr528);
                                             }
                                          }
                                       }
                                       §§goto(addr652);
                                    }
                                    §§goto(addr666);
                                 }
                                 addr98:
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                       addr409:
                                       if(§§pop())
                                       {
                                          if(_loc4_ || Boolean(param2))
                                          {
                                             §§push(param1 is TownHallFieldObjectVo);
                                             if(_loc4_ || _loc3_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc3_ && Boolean(param1)))
                                                   {
                                                      return this.fillUpTownHallVo(param1 as SpecialFieldObjectVo);
                                                   }
                                                   §§goto(addr550);
                                                }
                                                else
                                                {
                                                   §§goto(addr448);
                                                }
                                                addr666:
                                                return null;
                                             }
                                             addr556:
                                             §§push(§§pop());
                                             if(_loc3_ && Boolean(param2))
                                             {
                                             }
                                             §§goto(addr588);
                                          }
                                       }
                                       §§goto(addr490);
                                    }
                                    §§goto(addr119);
                                 }
                                 if(!§§pop())
                                 {
                                    if(_loc4_ || Boolean(param2))
                                    {
                                       addr572:
                                       §§pop();
                                       if(_loc4_ || Boolean(this))
                                       {
                                          §§goto(addr580);
                                       }
                                       §§goto(addr634);
                                    }
                                    §§goto(addr626);
                                 }
                                 §§goto(addr585);
                              }
                              addr352:
                              §§push(param1 is CitySquareFieldObjectVo);
                              if(!_loc3_)
                              {
                                 addr357:
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                       return this.fillUpCitySquareVo(param1 as CitySquareFieldObjectVo);
                                    }
                                 }
                                 else
                                 {
                                    §§push(param1 is AcademyFieldObjectVo);
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc4_ || Boolean(param2))
                                          {
                                             return this.fillUpAcademyVo(param1 as AcademyFieldObjectVo);
                                          }
                                       }
                                       else
                                       {
                                          §§push(param1 is SpecialFieldObjectVo);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr409);
                                          }
                                          §§goto(addr626);
                                       }
                                       §§goto(addr456);
                                    }
                                    else
                                    {
                                       §§goto(addr500);
                                    }
                                 }
                                 §§goto(addr482);
                              }
                              addr474:
                              if(§§pop())
                              {
                                 if(_loc4_ || Boolean(param2))
                                 {
                                    addr482:
                                    return this.fillUpScheduledDropVo(param1 as ScheduledDropFieldObjectVo);
                                 }
                                 addr539:
                                 return this.fillUpEmergencyVo(param1);
                              }
                              §§goto(addr550);
                           }
                           §§pop();
                           if(_loc4_)
                           {
                              §§push(param1.isReadyToInaugurate);
                              if(_loc4_)
                              {
                                 §§push(!§§pop());
                                 if(_loc4_ || Boolean(param2))
                                 {
                                    §§goto(addr119);
                                 }
                                 §§goto(addr591);
                              }
                              §§goto(addr311);
                           }
                           addr210:
                           return this.fillUpProductionVo(param1 as ProductionFieldObjectVo);
                        }
                        if(§§pop())
                        {
                           if(_loc4_ || _loc3_)
                           {
                              §§push(param1.isUnderConstruction());
                              if(_loc4_ || Boolean(param2))
                              {
                                 §§push(§§pop());
                                 if(!(_loc3_ && Boolean(param1)))
                                 {
                                    §§goto(addr98);
                                 }
                                 §§goto(addr572);
                              }
                              §§goto(addr652);
                           }
                           §§goto(addr129);
                        }
                        else
                        {
                           §§push(Boolean(param1));
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§goto(addr500);
                           }
                        }
                        §§goto(addr528);
                     }
                     if(!§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr626);
                  }
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        addr456:
                        return this.fillUpCinemaVo(param1 as CinemaFieldObjectVo);
                     }
                  }
                  else
                  {
                     §§push(param1 is ScheduledDropFieldObjectVo);
                     if(_loc4_)
                     {
                        §§goto(addr474);
                     }
                     else
                     {
                        §§goto(addr528);
                     }
                  }
                  §§goto(addr649);
               }
               §§push(param1 is ShopFieldObjectVo);
               if(!(_loc3_ && Boolean(param2)))
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        return this.fillUpShopVo(param1 as ShopFieldObjectVo);
                     }
                     §§goto(addr599);
                  }
                  else
                  {
                     §§push(param1 is DecorationFieldObjectVo);
                     if(_loc4_ || _loc3_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc3_ && Boolean(this)))
                           {
                              return fillUpDecoVo(param1 as DecorationFieldObjectVo);
                           }
                           §§goto(addr550);
                        }
                        else
                        {
                           §§push(param1 is PowerplantFieldObjectVo);
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    return this.fillUpPowerVo(param1 as PowerplantFieldObjectVo);
                                 }
                                 §§goto(addr352);
                              }
                              else
                              {
                                 §§push(param1 is BoulderObjectVo);
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§goto(addr311);
                                 }
                              }
                              §§goto(addr357);
                           }
                           §§goto(addr585);
                        }
                     }
                     §§goto(addr352);
                  }
                  §§goto(addr119);
               }
               §§goto(addr528);
            }
            else
            {
               §§push(param1 is ResidentialFieldObjectVo);
               if(_loc4_)
               {
                  §§goto(addr556);
               }
            }
            §§pop();
            if(!_loc3_)
            {
               §§push(param1 is PowerplantFieldObjectVo);
               if(_loc4_ || Boolean(param1))
               {
                  §§goto(addr626);
               }
               §§goto(addr652);
            }
            §§goto(addr119);
         }
         return fillUpInfrastructureDecorationVo(param1 as InfrastructureDecorationFieldObjectVo);
      }
      
      public function getVoForConfig(param1:ConfigPlayfieldItemDTO) : Object
      {
         return this.fillUpConfigPlayfieldItemVo(param1);
      }
      
      private function fillUpConfigPlayfieldItemVo(param1:ConfigPlayfieldItemDTO) : FieldInfoLayerConfigPlayfieldItemVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FieldInfoLayerConfigPlayfieldItemVo = new FieldInfoLayerConfigPlayfieldItemVo(param1);
         if(!(_loc4_ && Boolean(this)))
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(_loc4_ && Boolean(_loc2_))
            {
            }
            §§goto(addr52);
         }
         _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
         if(!_loc4_)
         {
            _loc2_.headerText = getBuildingNameByConfig(param1);
         }
         addr52:
         return _loc2_;
      }
      
      private function fillUpSecurityGradeVo(param1:BillboardObjectVo) : FieldInfoLayerSecurityGradeVo
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:FieldInfoLayerSecurityGradeVo = new FieldInfoLayerSecurityGradeVo();
         if(_loc6_ || Boolean(param1))
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(!_loc5_)
            {
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
               if(_loc5_ && Boolean(_loc2_))
               {
               }
               §§goto(addr58);
            }
         }
         _loc2_.headerText = getBuildingName(param1);
         if(!(_loc5_ && Boolean(this)))
         {
            _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.heat.info");
         }
         addr58:
         var _loc3_:Vector.<SecurityStatusComponentVo> = new Vector.<SecurityStatusComponentVo>();
         var _loc4_:Object = {};
         _loc4_.checks = false;
         if(_loc6_)
         {
            _loc4_.dept = ServerTagConstants.FIRE_DEPARTMENT;
            if(!_loc5_)
            {
               _loc4_.grade = this._securityMatrixProxy.getCurrentSecGradeByDepartment(param1.buildingDTO.id,ServerTagConstants.FIRE_DEPARTMENT);
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  if(_loc4_.grade != -1)
                  {
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        _loc3_.push(new SecurityStatusComponentVo(_loc4_));
                        if(_loc6_)
                        {
                        }
                        §§goto(addr202);
                     }
                     addr196:
                     if(_loc4_.grade != -1)
                     {
                        if(_loc6_)
                        {
                           §§goto(addr202);
                        }
                     }
                     §§goto(addr209);
                  }
                  _loc4_.dept = ServerTagConstants.POLICE_DEPARTMENT;
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     _loc4_.grade = this._securityMatrixProxy.getCurrentSecGradeByDepartment(param1.buildingDTO.id,ServerTagConstants.POLICE_DEPARTMENT);
                     if(_loc5_ && Boolean(_loc3_))
                     {
                     }
                     §§goto(addr209);
                  }
               }
               addr172:
               _loc4_.grade = this._securityMatrixProxy.getCurrentSecGradeByDepartment(param1.buildingDTO.id,ServerTagConstants.HOSPITAL);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  §§goto(addr196);
               }
               §§goto(addr209);
            }
         }
         if(_loc4_.grade != -1)
         {
            if(!_loc5_)
            {
               _loc3_.push(new SecurityStatusComponentVo(_loc4_));
               if(_loc5_ && Boolean(_loc2_))
               {
               }
               §§goto(addr202);
            }
            §§goto(addr209);
         }
         _loc4_.dept = ServerTagConstants.HOSPITAL;
         if(_loc6_)
         {
            §§goto(addr172);
         }
         addr202:
         _loc3_.push(new SecurityStatusComponentVo(_loc4_));
         if(!_loc5_)
         {
            addr209:
            _loc2_.securityGrades = _loc3_;
         }
         return _loc2_;
      }
      
      private function fillUpInfrastructureBuildingVo(param1:InfrastructureBuildingFieldObjectVo) : FieldInfoLayerInfrastructureBuildingVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FieldInfoLayerInfrastructureBuildingVo = new FieldInfoLayerInfrastructureBuildingVo();
         if(_loc4_ || Boolean(_loc2_))
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr79);
         }
         _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
         if(!(_loc3_ && Boolean(param1)))
         {
            _loc2_.headerText = getBuildingName(param1);
            if(_loc3_)
            {
            }
            §§goto(addr96);
         }
         _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.department.info");
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr79);
         }
         addr79:
         _loc2_.modifierValueVo = new ModifierValueVo(getEnergyValue(param1),getMoodValue(param1));
         if(!(_loc3_ && Boolean(param1)))
         {
            addr96:
            _loc2_.departmentProfessionalData = this.getDepartmentProfessionals(param1);
         }
         return _loc2_;
      }
      
      private function fillUpAcademyVo(param1:AcademyFieldObjectVo) : FieldInfoLayerAcademyVo
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc3_:ProfessionalDTO = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc6_:* = null;
         var _loc7_:String = null;
         var _loc8_:TimerBarComponentVo = null;
         var _loc2_:FieldInfoLayerAcademyVo = new FieldInfoLayerAcademyVo();
         if(_loc10_ || Boolean(this))
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(_loc10_)
            {
               _loc2_.headerText = getBuildingName(param1);
               if(!(_loc11_ && Boolean(this)))
               {
                  §§push(!param1.isUnderConstruction());
                  if(!_loc11_)
                  {
                     §§push(§§pop());
                     if(!(_loc11_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(!_loc11_)
                        {
                           if(§§pop())
                           {
                              if(_loc10_ || Boolean(_loc3_))
                              {
                                 §§pop();
                                 if(!_loc11_)
                                 {
                                    §§push(param1.buildingDTO.professionals);
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                    }
                                 }
                              }
                           }
                        }
                        addr100:
                        if(§§pop())
                        {
                           if(_loc10_ || Boolean(this))
                           {
                           }
                        }
                        addr122:
                        if(§§pop())
                        {
                           if(_loc11_ && Boolean(_loc3_))
                           {
                           }
                        }
                        _loc2_.modifier = new ModifierValueVo(getEnergyValue(param1),getMoodValue(param1));
                     }
                     §§pop();
                     if(_loc11_ && Boolean(_loc3_))
                     {
                     }
                  }
                  §§goto(addr100);
                  §§push(§§pop());
               }
               §§goto(addr122);
               §§push(param1.buildingDTO.professionals.length > 0);
            }
            _loc3_ = param1.buildingDTO.professionals[0];
            if(!(_loc11_ && Boolean(_loc2_)))
            {
               _loc2_.currentTraineeConfig = _loc3_;
               if(!_loc11_)
               {
                  §§push(LocaUtils.getString("rcl.professions.nameconvention","rcl.professions.nameconvention.fistnamelastname"));
                  if(!_loc11_)
                  {
                     §§push(§§pop());
                     if(_loc10_)
                     {
                        _loc4_ = §§pop();
                        if(_loc11_)
                        {
                        }
                        §§goto(addr100);
                     }
                  }
                  addr289:
                  _loc7_ = §§pop();
                  addr288:
                  if(_loc11_)
                  {
                  }
                  §§goto(addr100);
               }
               addr292:
               _loc2_.traineeName = StringUtil.substitute(_loc4_,_loc6_,_loc7_);
               §§goto(addr100);
            }
            if(_loc3_.gender == 1)
            {
               if(_loc10_)
               {
                  §§push("male");
                  if(_loc10_)
                  {
                  }
               }
               §§goto(addr100);
            }
            else
            {
               §§push("female");
            }
            §§push(§§pop());
            if(!(_loc11_ && Boolean(param1)))
            {
               _loc5_ = §§pop();
               if(_loc10_ || Boolean(_loc3_))
               {
                  §§push(LocaUtils);
                  §§push("rcl.professions.firstnames.");
                  if(!(_loc11_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop() + _loc5_);
                  }
                  §§push("rcl.professions.firstnames.");
                  if(!_loc11_)
                  {
                     §§push(§§pop() + _loc5_);
                     if(_loc10_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() + ".");
                        if(_loc10_ || Boolean(_loc3_))
                        {
                        }
                        addr224:
                        §§push(§§pop().getString(§§pop(),§§pop()));
                        if(_loc10_ || Boolean(param1))
                        {
                        }
                        §§goto(addr288);
                     }
                  }
                  §§goto(addr224);
                  §§push(§§pop() + _loc3_.name);
               }
               §§goto(addr292);
            }
            §§push(§§pop());
            if(_loc10_ || Boolean(this))
            {
               _loc6_ = §§pop();
               if(!(_loc11_ && Boolean(_loc2_)))
               {
                  §§push(LocaUtils);
                  §§push("rcl.professions.surnames.");
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop() + _loc5_);
                  }
                  §§push("rcl.professions.surnames.");
                  if(!_loc11_)
                  {
                     §§push(§§pop() + _loc5_);
                     if(_loc11_ && Boolean(param1))
                     {
                     }
                     addr285:
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(_loc10_)
                     {
                        §§goto(addr288);
                     }
                  }
                  §§push(§§pop() + ".");
                  if(!_loc11_)
                  {
                     §§push(§§pop() + _loc3_.surname);
                  }
                  §§goto(addr285);
               }
               §§goto(addr100);
            }
            §§goto(addr289);
         }
         var _loc9_:* = param1.currentAcademyMode;
         if(!(_loc11_ && Boolean(_loc3_)))
         {
            §§push(AcademyFieldObjectVo.ACADEMY_MODE_START);
            if(_loc10_)
            {
               §§push(_loc9_);
               if(!(_loc11_ && Boolean(param1)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc11_)
                     {
                        §§push(0);
                        if(!_loc10_)
                        {
                           addr502:
                        }
                     }
                  }
                  else
                  {
                     §§push(AcademyFieldObjectVo.ACADEMY_MODE_WAIT);
                     if(_loc10_ || Boolean(this))
                     {
                     }
                     addr492:
                     if(§§pop() !== _loc9_)
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr507);
                  if(!(_loc11_ && Boolean(this)))
                  {
                     §§goto(addr502);
                  }
                  §§goto(addr507);
               }
               addr476:
               if(§§pop() === §§pop())
               {
                  if(_loc10_)
                  {
                  }
                  §§goto(addr507);
               }
               else
               {
                  §§goto(addr492);
                  §§push(AcademyFieldObjectVo.ACADEMY_MODE_FINISH);
               }
               §§goto(addr494);
            }
            §§push(_loc9_);
            if(_loc10_)
            {
               §§goto(addr476);
            }
            §§goto(addr492);
         }
         §§push(1);
         if(_loc11_)
         {
         }
         addr507:
         switch(§§pop())
         {
            case 0:
               _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.school.start");
               if(_loc11_ && Boolean(_loc2_))
               {
                  addr354:
                  _loc2_.layerMode = INFOLAYER_HARVEST_WAIT;
                  if(!_loc11_)
                  {
                     _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.school.info.training");
                     if(!_loc11_)
                     {
                        _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
                        if(_loc10_)
                        {
                        }
                        break;
                     }
                  }
                  break;
               }
               _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.school.info.trainee");
               if(!_loc11_)
               {
                  _loc2_.layerMode = INFOLAYER_HARVEST_READY;
                  if(!_loc11_)
                  {
                     _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
                     if(_loc11_ && Boolean(param1))
                     {
                     }
                  }
                  break;
               }
               _loc8_ = this.getPhaseInfo(param1,ServerPhaseTypes.PRODUCTION);
               if(!(_loc11_ && Boolean(_loc2_)))
               {
                  _loc2_.harvestProgressVo = _loc8_;
                  if(_loc10_)
                  {
                     break;
                  }
               }
               addr406:
               _loc2_.layerMode = INFOLAYER_HARVEST_READY;
               if(_loc10_ || Boolean(_loc3_))
               {
                  addr416:
                  _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.school.info.finished");
                  if(_loc11_ && Boolean(_loc3_))
                  {
                  }
                  addr432:
                  break;
               }
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
               §§goto(addr432);
            case 1:
               _loc2_.preHeaderText = "";
               if(!_loc11_)
               {
                  §§goto(addr354);
               }
               break;
            case 2:
               _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.school.finish");
               if(_loc10_ || Boolean(param1))
               {
                  §§goto(addr406);
               }
               §§goto(addr416);
         }
         return _loc2_;
      }
      
      private function fillUpEmergencyVo(param1:BillboardObjectVo) : FieldInfoLayerEmergencyVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:EmergencyZoneLayerVo = null;
         var _loc4_:EmergencyMiniLayerProxy = null;
         var _loc2_:FieldInfoLayerEmergencyVo = new FieldInfoLayerEmergencyVo();
         if(_loc5_)
         {
            _loc2_.emergencyStatus = param1.emergencyState;
            if(_loc5_ || Boolean(param1))
            {
               _loc2_.icon_dynaLibName = LIB_PATH;
               if(!(_loc6_ && Boolean(this)))
               {
                  _loc2_.headerText = getBuildingName(param1);
                  if(!_loc6_)
                  {
                     §§push(param1.emergencyState);
                     if(_loc5_ || Boolean(this))
                     {
                        §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 _loc3_ = this._emergencyLayerProxy.getEmergencyZoneLayerVo(param1);
                                 if(_loc5_)
                                 {
                                    _loc2_.icon_dynaBmpSourceName = ICON_BIG_EMERGENCY;
                                    if(!(_loc6_ && Boolean(param1)))
                                    {
                                       _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.start");
                                       if(_loc5_)
                                       {
                                          _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.info.zones");
                                          if(_loc6_ && Boolean(_loc2_))
                                          {
                                          }
                                       }
                                       _loc2_.securityData = getSecurityVector(_loc3_);
                                       if(_loc6_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    _loc2_.timerVo = _loc3_.timerData;
                                 }
                              }
                              else
                              {
                                 addr178:
                                 _loc4_ = facade.retrieveProxy(EmergencyMiniLayerProxy.NAME) as EmergencyMiniLayerProxy;
                                 if(!_loc6_)
                                 {
                                    _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.fail");
                                    if(_loc5_)
                                    {
                                       _loc2_.damageData = _loc4_.getEmergencyDamagedVo(param1);
                                       if(_loc5_)
                                       {
                                       }
                                    }
                                    _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.info.fail");
                                 }
                              }
                           }
                           else
                           {
                              _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
                              if(_loc5_ || Boolean(this))
                              {
                              }
                           }
                           §§goto(addr248);
                        }
                        §§goto(addr170);
                     }
                     addr161:
                     §§push(EmergencyConstants.EMERGENCY_STATUS_FAIL);
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        addr170:
                        if(§§pop() == §§pop())
                        {
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              §§goto(addr178);
                           }
                        }
                        else
                        {
                           addr214:
                           if(param1.emergencyState == EmergencyConstants.EMERGENCY_STATUS_SUCCESS)
                           {
                              if(_loc5_ || Boolean(_loc2_))
                              {
                              }
                           }
                        }
                        §§goto(addr248);
                     }
                     §§goto(addr214);
                  }
                  _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.success");
                  if(_loc5_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr248);
               }
            }
            _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.emergency.info.success");
            addr248:
            return _loc2_;
         }
         §§push(param1.emergencyState);
         if(_loc5_ || Boolean(_loc3_))
         {
            §§goto(addr161);
         }
         §§goto(addr214);
      }
      
      private function fillUpCinemaVo(param1:CinemaFieldObjectVo) : FieldInfoLayerCinemaVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FieldInfoLayerCinemaVo = new FieldInfoLayerCinemaVo();
         if(!(_loc4_ && Boolean(this)))
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(!_loc4_)
            {
               _loc2_.headerText = getBuildingName(param1);
               if(_loc3_)
               {
               }
               addr56:
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
               if(!_loc4_)
               {
                  _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.cinema.text.available");
                  if(_loc3_ || Boolean(this))
                  {
                     addr74:
                  }
                  addr165:
                  _loc2_.moodEnergyModifierValueVo = new ModifierValueVo(getEnergyValue(param1),getMoodValue(param1));
               }
               else
               {
                  addr126:
                  _loc2_.icon_dynaBmpSourceName = ICON_BIG_X;
                  if(!_loc4_)
                  {
                     addr131:
                     _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.cinema.preHeader.maintenance");
                     if(_loc3_)
                     {
                        addr139:
                        §§goto(addr165);
                     }
                     else
                     {
                        _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.cinema.text.unAvailable");
                        addr145:
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§goto(addr165);
                        }
                     }
                  }
               }
               §§goto(addr175);
            }
            §§goto(addr107);
         }
         §§push(param1.videoAvailable);
         if(_loc3_ || Boolean(_loc2_))
         {
            if(§§pop())
            {
               if(_loc3_)
               {
                  _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.cinema.preHeader.available");
                  if(_loc4_)
                  {
                  }
                  §§goto(addr56);
               }
               §§goto(addr74);
            }
            else
            {
               _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.cinema.preHeader.unAvailable");
               if(_loc3_ || Boolean(this))
               {
                  §§push(param1.disabled);
                  if(_loc3_)
                  {
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           _loc2_.icon_dynaBmpSourceName = ICON_BIG_X;
                           if(_loc4_)
                           {
                              §§goto(addr126);
                           }
                        }
                        §§goto(addr145);
                     }
                     else
                     {
                        §§push(param1.inMaintenance);
                     }
                     §§goto(addr56);
                  }
               }
               addr107:
               _loc2_.infoText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.cinema.preHeader.disabled");
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr165);
               }
               else
               {
                  §§goto(addr131);
               }
            }
            §§goto(addr131);
         }
         if(§§pop())
         {
            if(_loc3_)
            {
               §§goto(addr126);
            }
            §§goto(addr139);
         }
         else
         {
            _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
            if(!_loc4_)
            {
               §§goto(addr145);
            }
         }
         §§goto(addr56);
      }
      
      private function fillUpScheduledDropVo(param1:ScheduledDropFieldObjectVo) : FieldInfoLayerScheduledDropVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:FieldInfoLayerScheduledDropVo = new FieldInfoLayerScheduledDropVo();
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(!_loc4_)
            {
               _loc2_.headerText = getBuildingName(param1);
               if(_loc5_ || Boolean(_loc2_))
               {
                  if(param1.isHarvestReady)
                  {
                     if(_loc5_ || Boolean(this))
                     {
                     }
                     §§goto(addr113);
                  }
                  else
                  {
                     _loc2_.flavourText = this.getScheduledVoFlavourText(param1,false);
                     if(!_loc4_)
                     {
                        addr91:
                        _loc2_.showHarvestProgress = true;
                        if(_loc5_)
                        {
                        }
                     }
                  }
                  §§goto(addr110);
               }
            }
            _loc2_.harvestProgress = this.getPhaseInfo(param1,ServerPhaseTypes.RANDOM_REWARD_HARVEST);
            if(_loc5_ || Boolean(_loc3_))
            {
               addr110:
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
            }
            §§goto(addr113);
         }
         _loc2_.flavourText = this.getScheduledVoFlavourText(param1,true);
         if(!(_loc4_ && Boolean(this)))
         {
            _loc2_.showHarvestProgress = false;
            if(_loc4_ && Boolean(param1))
            {
            }
            addr113:
            var _loc3_:CityImprovementProxy = facade.retrieveProxy(CityImprovementProxy.NAME) as CityImprovementProxy;
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(Boolean(_loc3_));
               if(_loc5_)
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§pop();
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(_loc3_.isImprovementActive(ServerTagConstants.CLIENT_BONUS_DAY));
                           if(_loc4_ && Boolean(this))
                           {
                           }
                        }
                        addr181:
                        _loc2_.icon_dynaBmpSourceName = ICON_BONUSDAY;
                     }
                  }
                  addr163:
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        _loc2_.icon_dynaLibName = LIB_PATH;
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr181);
                        }
                     }
                  }
               }
               §§goto(addr163);
               §§push(§§pop());
            }
            return _loc2_;
         }
         §§goto(addr91);
         §§goto(addr110);
      }
      
      private function getScheduledVoFlavourText(param1:ScheduledDropFieldObjectVo, param2:Boolean) : String
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(!param2)
            {
               §§push(param1.tagType);
            }
            loop0:
            while(true)
            {
               var _loc3_:* = §§pop();
               if(_loc5_)
               {
                  while(true)
                  {
                     §§push(ServerTagConstants.CHRISTMAS_TREE);
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        while(true)
                        {
                           §§push(_loc3_);
                           if(!_loc4_)
                           {
                              while(true)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    addr232:
                                    if(_loc5_)
                                    {
                                       while(true)
                                       {
                                          §§push(0);
                                          if(_loc5_)
                                          {
                                             while(true)
                                             {
                                             }
                                             addr219:
                                          }
                                       }
                                       addr216:
                                    }
                                    while(true)
                                    {
                                       addr233:
                                       while(true)
                                       {
                                          switch(§§pop())
                                          {
                                             case 0:
                                                §§push(LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.christmastree.text.untilnext"));
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   return §§pop();
                                                }
                                                continue loop0;
                                             case 1:
                                                §§push(LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.olympicStadium.text.untilnext"));
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   break loop0;
                                                }
                                                continue loop0;
                                             default:
                                                §§goto(addr234);
                                          }
                                       }
                                    }
                                    addr232:
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.CLIENT_OLYMPIC_STADIUM);
                                 }
                              }
                              addr213:
                           }
                           addr223:
                           while(true)
                           {
                              if(§§pop() !== §§pop())
                              {
                                 §§push(2);
                              }
                              §§goto(addr232);
                           }
                        }
                        addr203:
                     }
                     while(true)
                     {
                        §§goto(addr223);
                     }
                  }
                  addr194:
               }
               while(true)
               {
                  §§push(1);
                  if(_loc5_)
                  {
                  }
                  §§goto(addr232);
               }
            }
            §§goto(addr184);
         }
         §§push(param1.tagType);
         if(_loc5_)
         {
            _loc3_ = §§pop();
            if(!_loc4_)
            {
               §§push(ServerTagConstants.CHRISTMAS_TREE);
               if(!(_loc4_ && _loc3_))
               {
                  §§push(_loc3_);
                  if(_loc5_ || _loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc5_ || param2)
                        {
                           §§push(0);
                           if(!(_loc4_ && _loc3_))
                           {
                              §§goto(addr139);
                           }
                           §§goto(addr232);
                        }
                     }
                     else
                     {
                        §§push(ServerTagConstants.CLIENT_OLYMPIC_STADIUM);
                        if(_loc5_ || _loc3_)
                        {
                           §§push(_loc3_);
                           if(_loc4_)
                           {
                           }
                           §§goto(addr213);
                        }
                     }
                  }
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_ || param2)
                     {
                        §§push(1);
                        if(_loc5_)
                        {
                           §§goto(addr139);
                        }
                        §§goto(addr219);
                     }
                     §§goto(addr194);
                  }
                  else
                  {
                     §§push(2);
                     if(_loc5_ || param2)
                     {
                        addr139:
                        if(!_loc4_)
                        {
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.christmastree.text.harvestready"));
                                 if(!(_loc4_ && param2))
                                 {
                                    return §§pop();
                                 }
                                 break;
                              case 1:
                                 §§push(LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.olympicStadium.text.harvestready"));
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    return §§pop();
                                 }
                                 break;
                           }
                        }
                        else
                        {
                           §§goto(addr233);
                        }
                        addr234:
                        return "";
                     }
                  }
                  §§goto(addr232);
               }
               §§goto(addr203);
            }
            §§goto(addr216);
         }
         addr184:
         return §§pop();
      }
      
      private function fillUpConstructionVo(param1:BillboardObjectVo, param2:BillboardObject = null) : FieldInfoLayerConstructionVo
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc6_:ConfigPhaseDTO = null;
         var _loc7_:PhaseDTO = null;
         var _loc8_:ConfigPhaseDTO = null;
         var _loc9_:MiniLayerProxy = null;
         var _loc3_:FieldInfoLayerConstructionVo = new FieldInfoLayerConstructionVo();
         if(!(_loc13_ && Boolean(this)))
         {
            _loc3_.icon_dynaLibName = LIB_PATH;
            if(_loc12_ || Boolean(param2))
            {
               _loc3_.icon_dynaBmpSourceName = ICON_BIG_INFO;
               if(!(_loc13_ && Boolean(param1)))
               {
                  _loc3_.preHeaderText = "";
                  if(!_loc13_)
                  {
                     §§push(param1 is TownHallFieldObjectVo);
                     if(!(_loc13_ && Boolean(_loc3_)))
                     {
                        if(§§pop())
                        {
                           if(_loc12_)
                           {
                              _loc3_.headerText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.townHall.name");
                              if(_loc12_)
                              {
                                 addr95:
                                 _loc3_.constructionMode = this.checkConstructionPhase(param1);
                                 if(_loc12_ || Boolean(this))
                                 {
                                 }
                              }
                              addr178:
                              §§push(_loc3_.moveInMode);
                              if(!_loc13_)
                              {
                                 addr177:
                                 §§push(§§pop());
                              }
                              if(§§pop())
                              {
                                 if(_loc13_ && Boolean(this))
                                 {
                                 }
                              }
                           }
                        }
                        else
                        {
                           _loc3_.headerText = getBuildingName(param1);
                           if(!(_loc13_ && Boolean(param2)))
                           {
                              §§goto(addr95);
                           }
                        }
                        addr218:
                        var _loc4_:int = 0;
                        var _loc5_:int = 0;
                        var _loc10_:* = 0;
                        var _loc11_:* = param1.activePhases;
                        loop0:
                        while(true)
                        {
                           §§push(§§hasnext(_loc11_,_loc10_));
                           if(!_loc13_)
                           {
                              if(!§§pop())
                              {
                                 if(!_loc13_)
                                 {
                                    if(!_loc13_)
                                    {
                                       if(_loc12_ || Boolean(param2))
                                       {
                                          if(_loc6_)
                                          {
                                             if(_loc13_)
                                             {
                                             }
                                             §§goto(addr470);
                                          }
                                          addr441:
                                          §§push(_loc4_);
                                          if(!(_loc13_ && Boolean(_loc3_)))
                                          {
                                             addr449:
                                             §§push(§§pop() >= _loc5_);
                                             if(!(_loc13_ && Boolean(param2)))
                                             {
                                                if(§§pop())
                                                {
                                                   if(!_loc13_)
                                                   {
                                                      §§pop();
                                                      if(_loc12_ || Boolean(param1))
                                                      {
                                                         addr470:
                                                         addr472:
                                                         addr471:
                                                         if(Boolean(_loc4_))
                                                         {
                                                            if(_loc12_ || Boolean(_loc3_))
                                                            {
                                                               _loc3_.stepLabel = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.townHall.step",[_loc5_,_loc4_]);
                                                               if(_loc12_ || Boolean(param2))
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr505);
                                                         }
                                                         if(!param2)
                                                         {
                                                         }
                                                         §§goto(addr505);
                                                      }
                                                      addr505:
                                                      _loc9_ = facade.retrieveProxy(MiniLayerProxy.NAME) as MiniLayerProxy;
                                                      if(!_loc13_)
                                                      {
                                                         _loc3_.miniLayerVo = _loc9_.getConstructionVo(param2);
                                                      }
                                                      return _loc3_;
                                                   }
                                                }
                                             }
                                             §§goto(addr472);
                                          }
                                          §§goto(addr471);
                                       }
                                       §§push(0);
                                       if(!_loc13_)
                                       {
                                          _loc10_ = §§pop();
                                          if(_loc12_)
                                          {
                                          }
                                          addr438:
                                          if(_loc12_)
                                          {
                                             §§goto(addr441);
                                          }
                                          §§goto(addr470);
                                       }
                                       §§goto(addr449);
                                    }
                                    _loc11_ = param1.configPlayfieldItemVo.constructionPhases;
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc11_,_loc10_));
                                       break loop0;
                                    }
                                 }
                                 addr437:
                                 §§goto(addr438);
                              }
                              else
                              {
                                 _loc7_ = §§nextvalue(_loc10_,_loc11_);
                                 §§push(_loc7_.config);
                                 if(!(_loc13_ && Boolean(this)))
                                 {
                                    addr297:
                                    §§push(§§pop().phaseType);
                                    if(!(_loc13_ && Boolean(param2)))
                                    {
                                       addr333:
                                       §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                                       if(_loc12_ || Boolean(_loc3_))
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(!_loc13_)
                                          {
                                             §§push(§§pop());
                                             if(!_loc13_)
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc12_)
                                                   {
                                                      §§pop();
                                                      addr321:
                                                      if(_loc12_ || Boolean(_loc3_))
                                                      {
                                                         §§push(_loc7_.config);
                                                         if(_loc13_ && Boolean(param2))
                                                         {
                                                         }
                                                         addr330:
                                                         §§push(§§pop().phaseType);
                                                         §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                                                      }
                                                      §§push(_loc7_.config);
                                                      if(_loc12_ || Boolean(_loc3_))
                                                      {
                                                         §§goto(addr330);
                                                      }
                                                      _loc6_ = §§pop();
                                                      continue;
                                                   }
                                                }
                                             }
                                             addr310:
                                             if(!§§pop())
                                             {
                                                if(!_loc13_)
                                                {
                                                   §§pop();
                                                   if(_loc12_ || Boolean(_loc3_))
                                                   {
                                                      §§goto(addr321);
                                                   }
                                                   addr335:
                                                   §§goto(addr321);
                                                   §§push(_loc7_.config);
                                                }
                                             }
                                             if(!§§pop())
                                             {
                                                continue;
                                             }
                                             §§goto(addr335);
                                          }
                                          addr309:
                                          §§goto(addr310);
                                          §§push(§§pop());
                                       }
                                       §§goto(addr310);
                                       §§push(§§pop() == §§pop());
                                    }
                                    §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                                    if(_loc12_ || Boolean(_loc3_))
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(!_loc13_)
                                       {
                                          §§goto(addr309);
                                       }
                                       §§goto(addr310);
                                    }
                                    §§goto(addr333);
                                 }
                                 §§push(§§pop().phaseType);
                                 if(!_loc13_)
                                 {
                                    §§goto(addr297);
                                 }
                                 §§goto(addr330);
                              }
                           }
                           break;
                        }
                        while(true)
                        {
                           if(!§§pop())
                           {
                              §§goto(addr437);
                           }
                           else
                           {
                              _loc8_ = §§nextvalue(_loc10_,_loc11_);
                              §§push(_loc8_.phaseType);
                              if(_loc12_ || Boolean(param2))
                              {
                                 §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                                 if(!(_loc13_ && Boolean(param1)))
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc13_ && Boolean(param2)))
                                    {
                                       if(!§§pop())
                                       {
                                          if(_loc12_ || Boolean(this))
                                          {
                                             §§pop();
                                             addr424:
                                             if(_loc12_)
                                             {
                                                §§push(_loc8_.phaseType);
                                             }
                                             _loc4_++;
                                             if(!_loc13_)
                                             {
                                                if(_loc8_.phaseOrderId > _loc6_.phaseOrderId)
                                                {
                                                   continue;
                                                }
                                                if(!_loc12_)
                                                {
                                                   continue;
                                                }
                                             }
                                             _loc5_++;
                                             continue;
                                          }
                                       }
                                    }
                                    addr421:
                                    if(!§§pop())
                                    {
                                       continue;
                                    }
                                    if(_loc13_)
                                    {
                                       continue;
                                    }
                                    §§goto(addr424);
                                 }
                                 addr420:
                                 §§goto(addr421);
                                 §§push(§§pop() == §§pop());
                              }
                              §§goto(addr420);
                              §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                           }
                        }
                     }
                     addr148:
                     §§push(§§pop());
                     if(!(_loc13_ && Boolean(_loc3_)))
                     {
                        addr156:
                        if(!§§pop())
                        {
                           if(_loc13_ && Boolean(_loc3_))
                           {
                           }
                           §§goto(addr177);
                        }
                        §§goto(addr178);
                     }
                     §§pop();
                     if(_loc12_ || Boolean(param1))
                     {
                        §§goto(addr178);
                     }
                  }
                  addr186:
                  _loc3_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
                  if(_loc12_ || Boolean(this))
                  {
                  }
               }
               _loc3_.harvestProgressVo = this.getPhaseInfo(param1,ServerPhaseTypes.CREATE_CONSTRUCTION);
               if(_loc12_)
               {
                  if(_loc3_.harvestProgressVo.cycleLength <= 0)
                  {
                     if(_loc12_)
                     {
                     }
                  }
               }
               §§goto(addr218);
            }
            _loc3_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.build_info");
            §§goto(addr218);
         }
         _loc3_.moveInMode = this.checkMoveInPhase(param1);
         if(!_loc13_)
         {
            §§push(_loc3_.moveInMode);
            if(_loc12_ || Boolean(_loc3_))
            {
               if(§§pop())
               {
                  if(_loc12_ || Boolean(_loc3_))
                  {
                  }
                  §§goto(addr178);
               }
               addr139:
               §§push(_loc3_.constructionMode);
               if(_loc12_ || Boolean(_loc3_))
               {
                  §§goto(addr148);
               }
               §§goto(addr156);
            }
            §§goto(addr148);
         }
         _loc3_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.prod_commercial_movin");
         if(!_loc13_)
         {
            §§goto(addr139);
         }
         §§goto(addr186);
      }
      
      private function fillUpTownHallVo(param1:SpecialFieldObjectVo) : FieldInfoLayerTownHallVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:FieldInfoLayerTownHallVo = new FieldInfoLayerTownHallVo();
         if(_loc4_)
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(_loc4_ || Boolean(param1))
            {
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
               if(_loc4_ || Boolean(_loc2_))
               {
                  _loc2_.headerText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.townHall.name");
                  if(_loc4_ || Boolean(param1))
                  {
                     _loc2_.preHeaderText = "";
                     if(_loc4_)
                     {
                        §§push(_loc2_);
                        §§push(param1.isHarvestReady);
                        if(_loc4_ || _loc3_)
                        {
                           §§push(!§§pop());
                        }
                        §§pop().showHarvestProgress = §§pop();
                        if(_loc5_)
                        {
                        }
                        addr137:
                        _loc2_.levelText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.townHall.upgradeLevel",[param1.currentLevel]);
                        if(_loc4_ || Boolean(this))
                        {
                        }
                        §§goto(addr250);
                     }
                     §§goto(addr233);
                  }
               }
               _loc2_.harvestProgress = this.getPhaseInfo(param1,ServerPhaseTypes.RANDOM_REWARD_HARVEST);
               if(_loc4_)
               {
                  §§push(param1.isReadyForUpgrade());
                  if(_loc4_)
                  {
                     §§push(!§§pop());
                     if(_loc4_ || Boolean(param1))
                     {
                        §§push(§§pop());
                        if(_loc4_ || Boolean(this))
                        {
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 §§pop();
                                 if(!(_loc5_ && Boolean(param1)))
                                 {
                                    §§push(!param1.isReadyToInaugurate);
                                    if(_loc4_)
                                    {
                                    }
                                    addr180:
                                    if(§§pop())
                                    {
                                       if(!(_loc5_ && Boolean(_loc3_)))
                                       {
                                          addr188:
                                          _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       addr217:
                                       if(param1.isReadyForUpgrade())
                                       {
                                          if(_loc4_)
                                          {
                                             _loc2_.icon_dynaBmpSourceName = ICON_BIG_UPGRADE;
                                             if(_loc5_)
                                             {
                                             }
                                             §§goto(addr241);
                                          }
                                          _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.residential_upgrade_state");
                                          if(!_loc5_)
                                          {
                                             addr233:
                                             _loc2_.flavourText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.townHall.flavour.normal");
                                             if(!_loc5_)
                                             {
                                                addr241:
                                                _loc2_.levelText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.townHall.upgradeLevel",[param1.currentLevel]);
                                             }
                                             §§goto(addr250);
                                          }
                                          §§goto(addr241);
                                       }
                                    }
                                    §§goto(addr250);
                                 }
                                 addr214:
                                 §§goto(addr250);
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc4_ || Boolean(this))
                              {
                                 _loc2_.flavourText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.townHall.flavour.normal");
                                 if(!(_loc4_ || Boolean(_loc2_)))
                                 {
                                    addr173:
                                    §§push(param1.isReadyForUpgrade());
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr180);
                                 }
                                 addr250:
                                 var _loc3_:CityImprovementProxy = facade.retrieveProxy(CityImprovementProxy.NAME) as CityImprovementProxy;
                                 if(_loc4_)
                                 {
                                    §§push(Boolean(_loc3_));
                                    if(!(_loc5_ && Boolean(param1)))
                                    {
                                       §§goto(addr295);
                                    }
                                    §§pop();
                                    if(!(_loc5_ && Boolean(_loc3_)))
                                    {
                                       §§push(_loc3_.isImprovementActive(ServerTagConstants.CLIENT_BONUS_DAY));
                                       if(_loc4_)
                                       {
                                          §§goto(addr294);
                                       }
                                       §§goto(addr295);
                                    }
                                    §§goto(addr298);
                                 }
                                 _loc2_.icon_dynaBmpSourceName = ICON_BONUSDAY;
                                 addr295:
                                 if(§§pop())
                                 {
                                    if(_loc5_)
                                    {
                                    }
                                    addr294:
                                    §§push(§§pop());
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                       addr298:
                                       _loc2_.icon_dynaLibName = LIB_PATH;
                                       if(_loc4_ || Boolean(_loc3_))
                                       {
                                       }
                                    }
                                 }
                                 return _loc2_;
                              }
                              §§goto(addr188);
                           }
                           else
                           {
                              §§push(param1.isReadyToInaugurate);
                              if(!_loc5_)
                              {
                                 §§push(§§pop());
                              }
                           }
                           §§goto(addr217);
                        }
                        if(§§pop())
                        {
                           if(!_loc5_)
                           {
                              §§pop();
                              if(!_loc5_)
                              {
                                 §§goto(addr173);
                              }
                              §§goto(addr188);
                           }
                           §§goto(addr217);
                        }
                        §§goto(addr180);
                     }
                  }
                  §§push(!§§pop());
                  if(_loc4_)
                  {
                     §§goto(addr180);
                  }
                  §§goto(addr217);
               }
               §§goto(addr137);
            }
            _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.prod_commercial_movin");
            if(_loc4_)
            {
            }
            §§goto(addr214);
         }
         _loc2_.flavourText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.townHall.flavour.inaugurate");
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr214);
         }
         else
         {
            §§goto(addr233);
         }
      }
      
      private function fillUpCitySquareVo(param1:CitySquareFieldObjectVo) : FieldInfoLayerCitySquareVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:TimerBarComponentVo = null;
         var _loc4_:EventQuestVo = null;
         var _loc2_:FieldInfoLayerCitySquareVo = new FieldInfoLayerCitySquareVo();
         if(!(_loc6_ && Boolean(this)))
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(!_loc6_)
            {
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  _loc2_.headerText = getBuildingName(param1);
                  if(_loc6_)
                  {
                  }
                  §§goto(addr97);
               }
               addr57:
               _loc2_.eventState = param1.currentEventState;
               if(_loc5_)
               {
                  addr63:
                  §§push(param1.currentEventState);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     §§push(CitySquareFieldObjectVo.NONE);
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc6_)
                           {
                           }
                        }
                        addr106:
                        §§push(param1.currentEventState);
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(CitySquareFieldObjectVo.AVAILIBLE);
                           if(_loc5_ || Boolean(this))
                           {
                           }
                           addr231:
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 addr239:
                                 _loc2_.eventLabel = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.eventSquare.eventTime");
                                 if(!_loc6_)
                                 {
                                    addr247:
                                    _loc3_ = new TimerBarComponentVo();
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       _loc3_.startTime = this._eventProxy.runningEventQuestStartTime;
                                       if(_loc5_ || Boolean(this))
                                       {
                                          _loc3_.currentTime = param1.currentTimeStamp;
                                          if(!_loc6_)
                                          {
                                             _loc3_.cycleLength = this._eventProxy.runningEventQuestTotalDuration;
                                             if(_loc5_)
                                             {
                                             }
                                          }
                                          addr300:
                                          _loc2_.harvestProgress = _loc3_;
                                       }
                                       _loc3_.targetTime = this._eventProxy.targetRunningTime;
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          _loc3_.waitingForStart = false;
                                          if(!_loc6_)
                                          {
                                             §§goto(addr300);
                                          }
                                       }
                                    }
                                 }
                              }
                              §§goto(addr308);
                           }
                           §§goto(addr305);
                        }
                     }
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc6_ && Boolean(this)))
                        {
                           _loc2_.eventLabel = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.eventSquare.newEvent");
                           if(!_loc6_)
                           {
                              _loc3_ = new TimerBarComponentVo();
                              if(!_loc6_)
                              {
                                 _loc3_.startTime = this._eventProxy.availableEventQuestStartTime;
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    _loc3_.currentTime = this._timerProxy.currentTimeStamp;
                                    if(_loc5_ || Boolean(this))
                                    {
                                       _loc3_.cycleLength = this._eventProxy.availableEventQuestTotalDuration;
                                       if(_loc5_ || Boolean(_loc3_))
                                       {
                                          _loc3_.targetTime = this._eventProxy.targetAvailableTime;
                                          if(_loc6_)
                                          {
                                          }
                                       }
                                       _loc3_.waitingForStart = false;
                                       if(_loc6_ && Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 _loc2_.harvestProgress = _loc3_;
                                 if(_loc5_ || Boolean(param1))
                                 {
                                 }
                              }
                              return _loc2_;
                           }
                           §§goto(addr247);
                        }
                        §§goto(addr239);
                     }
                     §§push(param1.currentEventState);
                     if(_loc5_)
                     {
                     }
                     addr305:
                     if(param1.currentEventState == CitySquareFieldObjectVo.EXPIRED)
                     {
                        addr308:
                        _loc4_ = this._eventProxy.expiredEventQuest;
                        if(!_loc6_)
                        {
                           _loc2_.eventLabel = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.eventSquare.eventOvertime");
                        }
                        _loc3_ = new TimerBarComponentVo();
                        if(_loc5_)
                        {
                           _loc3_.startTime = _loc4_.quests[0].questDto.endTimeStamp;
                           if(_loc5_)
                           {
                              _loc3_.cycleLength = this._configProxy.config.balanceParameters[ServerBalanceParameterConstants.UPSELLING_OVERTIME].value;
                              if(_loc5_)
                              {
                                 §§push(_loc3_);
                                 §§push(_loc3_.startTime);
                                 if(!_loc6_)
                                 {
                                    §§push(§§pop() + _loc3_.cycleLength);
                                 }
                                 §§pop().targetTime = §§pop();
                                 if(_loc5_)
                                 {
                                    _loc3_.currentTime = this._timerProxy.currentTimeStamp;
                                    if(_loc6_)
                                    {
                                    }
                                 }
                              }
                              _loc3_.waitingForStart = false;
                              if(_loc6_)
                              {
                              }
                           }
                           §§goto(addr382);
                        }
                        _loc2_.harvestProgress = _loc3_;
                        §§goto(addr382);
                     }
                     addr382:
                     return _loc2_;
                  }
                  §§push(CitySquareFieldObjectVo.RUNNING);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                  }
                  §§goto(addr231);
               }
               _loc2_.eventLabel = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.eventSquare.noEvent");
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  addr97:
                  return _loc2_;
               }
               §§goto(addr106);
            }
         }
         _loc2_.preHeaderText = "";
         if(!_loc6_)
         {
            §§goto(addr57);
         }
         §§goto(addr63);
      }
      
      private function fillUpExpansionVo(param1:ExpansionFieldObjectVo) : FieldInfoLayerExpansionVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:FieldInfoLayerExpansionVo = new FieldInfoLayerExpansionVo();
         var _loc3_:FeatureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         if(!_loc5_)
         {
            _loc2_.isLocked = this._resourceProxy.userLevel < _loc3_.expansionBuyUnlockLevel;
            if(_loc4_ || Boolean(this))
            {
               _loc2_.unlockLevel = _loc3_.expansionBuyUnlockLevel;
               if(!(_loc5_ && Boolean(param1)))
               {
                  _loc2_.onSale = this._expansionSaleProxy.getIsExpansionOnSale(param1.configOrigin);
                  if(_loc4_ || Boolean(this))
                  {
                     _loc2_.icon_dynaLibName = LIB_PATH;
                     if(!_loc5_)
                     {
                        addr144:
                        if(_loc2_.isLocked)
                        {
                           if(_loc5_ && Boolean(_loc2_))
                           {
                           }
                           §§goto(addr167);
                        }
                        else
                        {
                           §§push(_loc2_);
                           if(_loc4_ || Boolean(this))
                           {
                              addr105:
                              if(!_loc2_.onSale)
                              {
                                 §§push(ICON_BIG_INFO);
                                 if(!_loc5_)
                                 {
                                    §§push(§§pop());
                                 }
                              }
                              §§pop().icon_dynaBmpSourceName = §§pop();
                              if(_loc4_)
                              {
                              }
                           }
                           §§goto(addr105);
                           §§push("infolayer_icon_sale");
                        }
                        _loc2_.hasSecretBuilding = param1.configOrigin.initialPlayfieldItems.length > 0;
                        if(_loc4_ || Boolean(param1))
                        {
                           addr159:
                           _loc2_.midText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansion.or");
                           if(_loc4_)
                           {
                              §§goto(addr167);
                           }
                           _loc2_.saleTimeTotal = this._expansionSaleProxy.getExpansionsaleTimeTotal(param1.configOrigin);
                           if(!_loc5_)
                           {
                              _loc2_.discountedRealCurrencyCost = LocaUtils.getThousendSeperatedNumber(this._expansionSaleProxy.getRCExpansionCosts(param1.configOrigin));
                              addr201:
                              if(_loc4_ || Boolean(_loc3_))
                              {
                              }
                              §§goto(addr167);
                           }
                        }
                     }
                  }
                  _loc2_.virtualCurrencyCost = LocaUtils.getThousendSeperatedNumber(this._expansionProxy.getVCExpansionCosts(param1.configOrigin));
                  §§goto(addr167);
               }
               addr115:
               _loc2_.headerText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansion.name");
               if(!_loc5_)
               {
                  _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansion.buy");
                  if(!_loc5_)
                  {
                     _loc2_.secretText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.expansion.secretBuilding");
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr144);
                     }
                     §§goto(addr159);
                  }
               }
               §§goto(addr201);
            }
            _loc2_.icon_dynaBmpSourceName = ICON_LOCKED;
            if(_loc5_)
            {
            }
            §§goto(addr115);
         }
         _loc2_.saleTimeLeft = this._expansionSaleProxy.getExpansionsaleTimeLeft(param1.configOrigin);
         if(!(_loc5_ && Boolean(this)))
         {
            §§goto(addr159);
         }
         addr167:
         _loc2_.realCurrencyCost = LocaUtils.getThousendSeperatedNumber(this._expansionProxy.getRCExpansionCosts(param1.configOrigin));
         if(_loc5_)
         {
         }
         return _loc2_;
      }
      
      private function fillUpBoulderVo(param1:BoulderObjectVo) : FieldInfoLayerBoulderVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FieldInfoLayerBoulderVo = new FieldInfoLayerBoulderVo();
         if(!(_loc3_ && _loc3_))
         {
            _loc2_.icon_dynaLibName = LIB_PATH;
            if(_loc4_ || _loc3_)
            {
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
               if(!_loc3_)
               {
                  §§push(param1.isStreetBoulder);
                  if(_loc4_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.streetboulder_destroy");
                           if(_loc4_)
                           {
                           }
                        }
                        addr88:
                        §§push(_loc2_);
                        §§push(LocaUtils);
                        §§push("rcl.citysquarequests.");
                        if(_loc4_)
                        {
                           §§push(§§pop() + this._eventProxy.currentRunningEventQuestLocaleId);
                        }
                        §§push("rcl.citysquarequests.");
                        if(!_loc3_)
                        {
                           §§push(§§pop() + this._eventProxy.currentRunningEventQuestLocaleId);
                           if(_loc4_)
                           {
                           }
                           addr114:
                           §§pop().headerText = §§pop().getString(§§pop(),§§pop() + param1.configPlayfieldItemVo.localeId);
                           §§goto(addr110);
                        }
                        §§push(§§pop() + ".boulder.bouldername.");
                        if(_loc4_)
                        {
                           addr110:
                           if(_loc4_ || Boolean(_loc2_))
                           {
                           }
                           return _loc2_;
                        }
                        §§goto(addr114);
                     }
                     else
                     {
                        _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.boulder_destroy");
                        if(!_loc3_)
                        {
                           addr69:
                           §§push(param1.isEventBoulder);
                           if(_loc4_)
                           {
                              if(§§pop())
                              {
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§goto(addr88);
                                 }
                              }
                              else
                              {
                                 _loc2_.headerText = getBuildingName(param1);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              addr161:
                              §§push(_loc2_.affordable);
                           }
                        }
                     }
                  }
                  if(!§§pop())
                  {
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr114);
               }
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_X;
               if(_loc4_ || Boolean(this))
               {
                  addr176:
                  _loc2_.preHeaderText = null;
               }
               §§goto(addr114);
            }
            §§goto(addr69);
         }
         _loc2_.demolitionCosts = param1.demolitionCosts;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc2_.vcStock = this._resourceProxy.ingameCurrency;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr161);
            }
            §§goto(addr176);
         }
         §§goto(addr114);
      }
      
      private function fillUpPowerVo(param1:PowerplantFieldObjectVo) : FieldInfoLayerPowerPlantVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:TimerBarComponentVo = null;
         var _loc2_:FieldInfoLayerPowerPlantVo = new FieldInfoLayerPowerPlantVo();
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(!param1.isConnectedToStreet)
            {
               if(!_loc4_)
               {
                  _loc2_.preHeaderText = "";
                  if(!(_loc4_ && Boolean(this)))
                  {
                     _loc2_.headerText = getBuildingName(param1);
                     if(_loc5_ || Boolean(param1))
                     {
                        _loc2_.icon_dynaLibName = LIB_PATH;
                        if(_loc5_ || Boolean(param1))
                        {
                        }
                        addr184:
                        §§push(_loc2_.moveInMode);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           addr193:
                           §§push(!§§pop());
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              addr201:
                              addr202:
                              if(§§pop())
                              {
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§pop();
                                    if(!_loc4_)
                                    {
                                       addr213:
                                       §§push(_loc2_.constructionMode);
                                       if(_loc5_ || Boolean(_loc3_))
                                       {
                                          addr222:
                                          §§push(!§§pop());
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       addr241:
                                       if(§§pop())
                                       {
                                          if(!_loc4_)
                                          {
                                             addr244:
                                             _loc3_ = this.getPhaseInfo(param1,ServerPhaseTypes.CREATE_CONSTRUCTION);
                                             if(_loc5_)
                                             {
                                                if(_loc3_.cycleLength <= 0)
                                                {
                                                   if(!(_loc4_ && Boolean(param1)))
                                                   {
                                                      _loc3_ = null;
                                                      if(!_loc4_)
                                                      {
                                                         _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.build_info");
                                                      }
                                                   }
                                                }
                                                _loc2_.harvestProgressVo = _loc3_;
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(_loc2_.moveInMode);
                                       }
                                       §§goto(addr297);
                                    }
                                    §§goto(addr291);
                                 }
                              }
                              if(§§pop())
                              {
                                 if(_loc5_)
                                 {
                                    return _loc2_;
                                 }
                                 §§goto(addr291);
                              }
                              else if(param1.isConnectedToStreet)
                              {
                                 if(_loc5_)
                                 {
                                    §§push(_loc2_.constructionMode);
                                    if(!_loc4_)
                                    {
                                       §§goto(addr241);
                                    }
                                 }
                              }
                              §§goto(addr241);
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              §§goto(addr291);
                           }
                        }
                        §§goto(addr241);
                     }
                     addr160:
                     §§push(param1.isConnectedToStreet);
                     if(_loc5_)
                     {
                        §§push(§§pop());
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           if(§§pop())
                           {
                              if(!_loc4_)
                              {
                                 §§pop();
                                 if(_loc5_ || Boolean(this))
                                 {
                                    §§goto(addr184);
                                 }
                                 §§goto(addr241);
                              }
                              §§goto(addr193);
                           }
                           §§goto(addr201);
                        }
                        §§goto(addr202);
                     }
                     §§goto(addr222);
                  }
                  _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
                  if(_loc5_)
                  {
                     _loc2_.harvestProgressVo = null;
                     if(_loc5_ || Boolean(this))
                     {
                     }
                     §§goto(addr184);
                  }
               }
            }
            _loc2_.constructionMode = this.checkConstructionPhase(param1);
            if(_loc5_ || Boolean(param1))
            {
               _loc2_.moveInMode = this.checkMoveInPhase(param1);
               if(_loc5_ || Boolean(_loc3_))
               {
               }
               §§goto(addr213);
            }
         }
         _loc2_.headerText = getBuildingName(param1);
         if(!_loc4_)
         {
            _loc2_.preHeaderText = "";
            if(_loc5_)
            {
               _loc2_.icon_dynaLibName = LIB_PATH;
               if(_loc5_)
               {
                  _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
                  if(_loc5_ || Boolean(this))
                  {
                     _loc2_.harvestProgressVo = null;
                     if(_loc5_)
                     {
                     }
                     §§goto(addr213);
                  }
                  _loc2_.modifierValueVo = new ModifierValueVo(getEnergyValue(param1),getMoodValue(param1));
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr160);
                  }
                  addr291:
                  _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.prod_commercial_movin");
                  addr297:
                  return _loc2_;
               }
               §§goto(addr184);
            }
         }
         §§goto(addr244);
      }
      
      private function fillUpShopVo(param1:ShopFieldObjectVo) : FieldInfoLayerShopVo
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc3_:TimerBarComponentVo = null;
         var _loc6_:ShopStockGoodVo = null;
         var _loc7_:ResidentialNeedVo = null;
         var _loc2_:FieldInfoLayerShopVo = new FieldInfoLayerShopVo();
         if(!_loc10_)
         {
            if(!param1.isConnectedToStreet)
            {
               if(_loc11_)
               {
                  _loc2_.icon_dynaLibName = LIB_PATH;
                  if(_loc10_)
                  {
                  }
               }
               _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  _loc2_.preHeaderText = "";
                  if(_loc11_ || Boolean(_loc2_))
                  {
                  }
               }
               §§goto(addr76);
            }
            §§goto(addr78);
         }
         _loc2_.headerText = getBuildingName(param1);
         if(!_loc10_)
         {
            _loc2_.layerMode = INFOLAYER_HARVEST_WAIT;
            if(_loc10_ && Boolean(param1))
            {
               addr78:
               _loc3_ = this.getPhaseInfo(param1,ServerPhaseTypes.CREATE_CONSTRUCTION);
               if(_loc11_)
               {
                  _loc2_.icon_dynaLibName = LIB_PATH;
                  if(_loc11_)
                  {
                     _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
                     if(_loc11_)
                     {
                     }
                     addr120:
                     _loc3_ = null;
                     if(_loc11_ || Boolean(this))
                     {
                        addr163:
                        _loc2_.constructionMode = this.checkConstructionPhase(param1);
                        if(_loc11_)
                        {
                           _loc2_.moveInMode = this.checkMoveInPhase(param1);
                           if(!_loc10_)
                           {
                              §§push(_loc2_.constructionMode);
                              if(_loc11_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc11_)
                                    {
                                    }
                                    addr248:
                                    var _loc4_:ShopDetailViewVo = this._mainLayerProxy.getShopDetailViewVo(param1,false) as ShopDetailViewVo;
                                    var _loc5_:Boolean = true;
                                    for each(_loc6_ in _loc4_.storeStock)
                                    {
                                       _loc7_ = mockData(_loc6_.goodVo.gfxId);
                                       if(_loc11_ || Boolean(_loc3_))
                                       {
                                          if(_loc6_.stockCurrent <= 0)
                                          {
                                             if(_loc11_ || Boolean(_loc2_))
                                             {
                                             }
                                             addr317:
                                             _loc7_.maxAmount = _loc6_.stockMax;
                                             if(!(_loc10_ && Boolean(_loc3_)))
                                             {
                                                addr328:
                                                _loc7_.requiredAmount = _loc6_.consumeAmount;
                                                if(!_loc10_)
                                                {
                                                   _loc2_.residentialNeedVoList.addItem(_loc7_);
                                                }
                                             }
                                             continue;
                                          }
                                          addr311:
                                          _loc7_.stockAmount = _loc6_.stockCurrent;
                                          if(!_loc10_)
                                          {
                                             §§goto(addr317);
                                          }
                                          §§goto(addr328);
                                       }
                                       _loc7_.available = false;
                                       if(!(_loc10_ && Boolean(this)))
                                       {
                                          _loc5_ = false;
                                          if(_loc11_)
                                          {
                                             §§goto(addr311);
                                          }
                                       }
                                       §§goto(addr328);
                                    }
                                    if(!_loc10_)
                                    {
                                       if(_loc5_)
                                       {
                                          if(!_loc10_)
                                          {
                                             _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
                                             if(_loc11_)
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.commercials_fillup");
                                          if(!_loc10_)
                                          {
                                             addr369:
                                             _loc2_.modifierValueVo = new ModifierValueVo(getEnergyValue(param1),getMoodValue(param1));
                                          }
                                       }
                                       return _loc2_;
                                    }
                                    §§goto(addr369);
                                 }
                                 addr199:
                                 §§push(_loc2_.moveInMode);
                                 if(!_loc10_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc10_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr230);
                              }
                              addr226:
                              if(!§§pop())
                              {
                                 if(_loc11_)
                                 {
                                    addr230:
                                    §§pop();
                                    if(_loc11_)
                                    {
                                       addr238:
                                       §§push(_loc2_.moveInMode);
                                       if(!_loc10_)
                                       {
                                          §§push(§§pop());
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc10_ && Boolean(_loc2_))
                                          {
                                          }
                                       }
                                       §§goto(addr248);
                                    }
                                    return _loc2_;
                                 }
                              }
                              §§goto(addr238);
                           }
                           _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.build_info");
                           if(!_loc10_)
                           {
                              §§goto(addr199);
                           }
                        }
                        addr214:
                        §§push(_loc2_.constructionMode);
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop());
                           if(_loc10_)
                           {
                           }
                           §§goto(addr238);
                        }
                        §§goto(addr226);
                     }
                     _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.prod_commercial_movin");
                     if(_loc11_)
                     {
                        §§goto(addr214);
                     }
                     §§goto(addr199);
                  }
                  _loc2_.preHeaderText = "";
                  if(!_loc10_)
                  {
                     _loc2_.headerText = getBuildingName(param1);
                     if(!(_loc10_ && Boolean(_loc3_)))
                     {
                        if(_loc3_.cycleLength <= 0)
                        {
                           if(!_loc10_)
                           {
                              §§goto(addr120);
                           }
                        }
                        else
                        {
                           _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
                           if(_loc11_ || Boolean(param1))
                           {
                              _loc2_.harvestProgressVo = _loc3_;
                              if(_loc10_ && Boolean(_loc3_))
                              {
                              }
                           }
                        }
                     }
                     _loc2_.preHeaderText = "";
                     if(_loc10_ && Boolean(_loc3_))
                     {
                     }
                  }
                  §§goto(addr163);
               }
               return _loc2_;
            }
         }
         addr76:
         return _loc2_;
      }
      
      private function fillUpProductionVo(param1:ProductionFieldObjectVo) : FieldInfoLayerProductionVo
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc5_:* = 0;
         var _loc7_:* = NaN;
         var _loc8_:TimerBarComponentVo = null;
         var _loc2_:FieldInfoLayerProductionVo = new FieldInfoLayerProductionVo();
         var _loc3_:ProductionDetailViewVo = this._mainLayerProxy.getProductionDetailViewVo(param1);
         var _loc4_:Boolean = param1.isConnectedToStreet;
         §§push(_loc4_);
         if(!(_loc11_ && Boolean(_loc2_)))
         {
            if(!§§pop())
            {
               if(!(_loc11_ && Boolean(param1)))
               {
                  _loc2_.icon_dynaLibName = LIB_PATH;
                  addr79:
                  if(!_loc11_)
                  {
                     _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
                     if(_loc12_)
                     {
                        _loc2_.preHeaderText = "";
                        if(_loc12_)
                        {
                        }
                        addr84:
                        _loc2_.enableProgressSumBar = false;
                        if(_loc12_ || Boolean(_loc3_))
                        {
                           _loc2_.layerMode = INFOLAYER_HARVEST_WAIT;
                           if(_loc12_)
                           {
                              §§goto(addr99);
                           }
                           else
                           {
                              addr156:
                           }
                        }
                        addr245:
                        §§push(getPhaseOutputGoods(param1,ServerPhaseTypes.PRODUCTION));
                        if(!_loc11_)
                        {
                           §§push(§§pop());
                        }
                        var _loc6_:* = §§pop();
                        if(_loc12_ || Boolean(this))
                        {
                           §§push(this._globalBalanceProxy.energyOutputModifier);
                           if(!_loc11_)
                           {
                              if(§§pop() >= 1)
                              {
                                 if(!(_loc11_ && Boolean(_loc3_)))
                                 {
                                    §§push(Math.ceil(_loc6_ * this._globalBalanceProxy.energyOutputModifier - _loc6_));
                                    if(_loc12_ || Boolean(_loc3_))
                                    {
                                    }
                                 }
                                 addr536:
                                 _loc2_.icon_dynaLibName = LIB_PATH;
                                 if(!(_loc11_ && Boolean(_loc3_)))
                                 {
                                    addr546:
                                    _loc2_.icon_dynaBmpSourceName = ICON_BIG_INFO;
                                    if(_loc12_)
                                    {
                                       _loc2_.preHeaderText = "";
                                       if(_loc12_)
                                       {
                                          _loc2_.headerText = getBuildingName(param1);
                                          if(_loc11_ && Boolean(_loc2_))
                                          {
                                          }
                                          §§goto(addr861);
                                       }
                                    }
                                    addr573:
                                    _loc8_ = this.getPhaseInfo(param1,ServerPhaseTypes.PRODUCTION);
                                    addr568:
                                    if(_loc12_)
                                    {
                                       §§push(_loc3_.currentProductionIndex == -1);
                                       if(_loc12_)
                                       {
                                          §§push(!§§pop());
                                          if(_loc12_)
                                          {
                                             §§push(§§pop());
                                             if(!(_loc11_ && Boolean(_loc3_)))
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc12_ || Boolean(_loc2_))
                                                   {
                                                   }
                                                   addr769:
                                                   §§push(§§pop());
                                                   if(_loc12_ || Boolean(this))
                                                   {
                                                   }
                                                   addr806:
                                                   if(§§pop())
                                                   {
                                                      if(_loc12_)
                                                      {
                                                         addr809:
                                                         §§pop();
                                                         §§goto(addr825);
                                                      }
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(_loc12_)
                                                      {
                                                         §§goto(addr825);
                                                      }
                                                   }
                                                   §§goto(addr825);
                                                }
                                                addr617:
                                                if(§§pop())
                                                {
                                                   if(_loc12_ || Boolean(this))
                                                   {
                                                      _loc2_.imageTextValueVoArrayList = getProductionIconValueList(_loc3_);
                                                      if(_loc11_)
                                                      {
                                                      }
                                                      addr682:
                                                      §§goto(addr825);
                                                   }
                                                   addr717:
                                                   §§push(_loc2_.constructionMode);
                                                   if(!_loc11_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(_loc12_)
                                                         {
                                                            _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.build_info");
                                                            if(_loc11_ && Boolean(param1))
                                                            {
                                                            }
                                                            §§goto(addr817);
                                                         }
                                                         addr757:
                                                         §§push(_loc2_.moveInMode);
                                                         if(_loc12_)
                                                         {
                                                            addr761:
                                                            §§push(!§§pop());
                                                            if(!(_loc11_ && Boolean(_loc3_)))
                                                            {
                                                               §§goto(addr769);
                                                            }
                                                            addr805:
                                                            §§goto(addr806);
                                                            §§push(§§pop());
                                                         }
                                                         §§goto(addr769);
                                                      }
                                                      §§goto(addr737);
                                                   }
                                                   §§goto(addr809);
                                                }
                                                §§push(_loc6_);
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   addr664:
                                                   §§push(0);
                                                   if(!(_loc11_ && Boolean(this)))
                                                   {
                                                      if(§§pop() <= §§pop())
                                                      {
                                                         if(_loc12_ || Boolean(this))
                                                         {
                                                            _loc2_.hideSumComponent = true;
                                                            if(_loc11_)
                                                            {
                                                            }
                                                            §§goto(addr717);
                                                         }
                                                         §§goto(addr682);
                                                      }
                                                      §§push(_loc8_.cycleLength);
                                                   }
                                                   if(§§pop() > §§pop())
                                                   {
                                                      if(!_loc11_)
                                                      {
                                                         _loc2_.enableProgressSumBar = true;
                                                         if(_loc12_)
                                                         {
                                                            _loc2_.harvestProgressVo = _loc8_;
                                                            if(_loc11_ && Boolean(_loc2_))
                                                            {
                                                               §§goto(addr737);
                                                            }
                                                         }
                                                         §§goto(addr682);
                                                      }
                                                      §§goto(addr809);
                                                   }
                                                   else
                                                   {
                                                      _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
                                                      if(_loc12_)
                                                      {
                                                         _loc2_.enableProgressSumBar = false;
                                                         if(!(_loc11_ && Boolean(param1)))
                                                         {
                                                            _loc2_.constructionMode = this.checkConstructionPhase(param1);
                                                            if(!_loc11_)
                                                            {
                                                               addr705:
                                                               _loc2_.moveInMode = this.checkMoveInPhase(param1);
                                                               if(_loc12_ || Boolean(param1))
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr757);
                                                         }
                                                         §§goto(addr717);
                                                      }
                                                   }
                                                   §§goto(addr809);
                                                }
                                                §§goto(addr664);
                                                §§push(0);
                                             }
                                             if(§§pop())
                                             {
                                                if(_loc12_ || Boolean(_loc3_))
                                                {
                                                   addr737:
                                                   §§push(_loc2_.moveInMode);
                                                   if(!_loc11_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(_loc12_ || Boolean(_loc3_))
                                                         {
                                                            _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.prod_commercial_movin");
                                                            if(_loc12_)
                                                            {
                                                            }
                                                            §§goto(addr825);
                                                         }
                                                      }
                                                      §§goto(addr757);
                                                   }
                                                   §§pop();
                                                   if(_loc12_ || Boolean(_loc3_))
                                                   {
                                                   }
                                                   addr825:
                                                   if(!(_loc11_ && Boolean(param1)))
                                                   {
                                                      addr817:
                                                      §§push(param1.isIdle);
                                                      if(_loc12_)
                                                      {
                                                         §§push(§§pop());
                                                      }
                                                   }
                                                   _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.production_trigger");
                                                   §§push(_loc2_);
                                                   §§push(this);
                                                   §§push(ICON_PRODUCT);
                                                   §§push(_loc6_);
                                                   if(!(_loc11_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(§§pop() + _loc7_);
                                                   }
                                                   §§pop().sumVo = §§pop().buildImageTextValueVO(§§pop(),§§pop(),true);
                                                   if(_loc11_ && Boolean(_loc2_))
                                                   {
                                                   }
                                                   §§goto(addr861);
                                                }
                                                addr802:
                                                §§push(!§§pop());
                                                if(_loc11_)
                                                {
                                                }
                                                §§goto(addr769);
                                             }
                                             §§goto(addr805);
                                          }
                                       }
                                       §§pop();
                                       if(!(_loc11_ && Boolean(_loc2_)))
                                       {
                                          §§push(param1.isIdle);
                                          if(!_loc11_)
                                          {
                                             §§push(!§§pop());
                                             if(!_loc11_)
                                             {
                                                §§goto(addr617);
                                             }
                                             §§goto(addr761);
                                          }
                                          §§goto(addr802);
                                       }
                                       §§goto(addr705);
                                    }
                                    §§push(_loc2_.constructionMode);
                                    if(_loc12_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr802);
                                    }
                                    §§goto(addr769);
                                 }
                                 addr854:
                                 _loc2_.sumVo.nameText = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.total");
                                 §§goto(addr861);
                              }
                              else
                              {
                                 §§push(Math.floor(_loc6_ * this._globalBalanceProxy.energyOutputModifier - _loc6_));
                              }
                              _loc7_ = §§pop();
                              if(_loc12_)
                              {
                                 addr309:
                                 §§push(_loc5_);
                                 if(!(_loc11_ && Boolean(_loc2_)))
                                 {
                                    §§push(INFOLAYER_HARVEST_READY);
                                    if(!_loc11_)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc12_)
                                          {
                                             _loc2_.icon_dynaLibName = LIB_PATH;
                                             if(_loc12_)
                                             {
                                                _loc2_.icon_dynaBmpSourceName = ICON_BIG_ALERT;
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   _loc2_.preHeaderText = "";
                                                   if(_loc12_ || Boolean(_loc3_))
                                                   {
                                                      §§push(param1.upgradeReady);
                                                      if(!_loc11_)
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc11_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(!(_loc11_ && Boolean(param1)))
                                                               {
                                                                  §§pop();
                                                                  if(!_loc11_)
                                                                  {
                                                                     §§push(param1.isInBuildMode);
                                                                     if(_loc11_ && Boolean(param1))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr390:
                                                                  _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.production_upgrade_state");
                                                                  if(_loc12_ || Boolean(_loc2_))
                                                                  {
                                                                  }
                                                                  addr478:
                                                                  _loc2_.icon_dynaBmpSourceName = ICON_BIG_UPGRADE;
                                                                  if(!_loc11_)
                                                                  {
                                                                     _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.production_upgrade_state");
                                                                     if(_loc12_)
                                                                     {
                                                                     }
                                                                  }
                                                                  addr498:
                                                                  addr501:
                                                                  addr500:
                                                                  if(_loc3_.currentProductionIndex != -1)
                                                                  {
                                                                     if(!_loc11_)
                                                                     {
                                                                        _loc2_.imageTextValueVoArrayList = getProductionIconValueList(_loc3_);
                                                                        if(_loc11_ && Boolean(param1))
                                                                        {
                                                                        }
                                                                        §§goto(addr573);
                                                                     }
                                                                  }
                                                                  §§push(this.getPhaseInfo(param1,ServerPhaseTypes.PRODUCTION));
                                                                  if(_loc12_)
                                                                  {
                                                                     _loc8_ = §§pop();
                                                                     if(!_loc11_)
                                                                     {
                                                                        _loc2_.harvestProgressVo = _loc8_;
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr573);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         §§push(!§§pop());
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(_loc11_)
                                                         {
                                                         }
                                                         addr417:
                                                         §§push(_loc3_.currentProductionIndex);
                                                         if(!_loc11_)
                                                         {
                                                            §§push(-1);
                                                            if(!_loc11_)
                                                            {
                                                               if(§§pop() != §§pop())
                                                               {
                                                                  if(_loc12_ || Boolean(this))
                                                                  {
                                                                     _loc2_.imageTextValueVoArrayList = getProductionIconValueList(_loc3_);
                                                                     if(_loc12_)
                                                                     {
                                                                     }
                                                                     §§goto(addr568);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr478);
                                                                  }
                                                               }
                                                               _loc2_.headerText = getBuildingName(param1);
                                                               if(_loc12_)
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr501);
                                                         }
                                                         §§goto(addr500);
                                                      }
                                                      else
                                                      {
                                                         _loc2_.preHeaderText = LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.production_collect");
                                                         if(_loc12_ || Boolean(this))
                                                         {
                                                            §§goto(addr417);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr546);
                                                }
                                                addr861:
                                                var _loc9_:CityImprovementProxy = facade.retrieveProxy(CityImprovementProxy.NAME) as CityImprovementProxy;
                                                §§push(Boolean(_loc9_));
                                                if(!(_loc11_ && Boolean(_loc3_)))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!_loc11_)
                                                      {
                                                         §§pop();
                                                         §§goto(addr925);
                                                      }
                                                   }
                                                }
                                                if(§§pop())
                                                {
                                                   if(!(_loc11_ && Boolean(this)))
                                                   {
                                                      _loc2_.icon_dynaLibName = LIB_PATH;
                                                      if(_loc11_)
                                                      {
                                                      }
                                                   }
                                                   _loc2_.icon_dynaBmpSourceName = ICON_BONUSDAY;
                                                }
                                                addr925:
                                                if(!(_loc11_ && Boolean(_loc3_)))
                                                {
                                                   §§push(_loc9_.isImprovementActive(ServerTagConstants.CLIENT_BONUS_DAY));
                                                   if(_loc12_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop());
                                                   }
                                                }
                                                return _loc2_;
                                             }
                                             §§goto(addr417);
                                          }
                                          _loc2_.headerText = getBuildingName(param1);
                                          if(_loc11_)
                                          {
                                          }
                                          §§goto(addr478);
                                       }
                                       else
                                       {
                                          §§push(_loc5_);
                                          if(_loc12_ || Boolean(param1))
                                          {
                                          }
                                          addr532:
                                          §§push(INFOLAYER_HARVEST_WAIT);
                                       }
                                       §§goto(addr809);
                                    }
                                    addr533:
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc12_)
                                       {
                                       }
                                       §§goto(addr854);
                                    }
                                    §§goto(addr809);
                                 }
                                 §§push(INFOLAYER_UPDATE_READY);
                                 if(!_loc11_)
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc12_)
                                       {
                                          _loc2_.icon_dynaLibName = LIB_PATH;
                                          if(_loc12_ || Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr478);
                                       }
                                       §§goto(addr854);
                                    }
                                    else
                                    {
                                       §§goto(addr532);
                                       §§push(_loc5_);
                                    }
                                    §§goto(addr809);
                                 }
                                 §§goto(addr533);
                              }
                              §§goto(addr536);
                           }
                           _loc7_ = §§pop();
                           if(_loc12_)
                           {
                              §§goto(addr309);
                           }
                           §§goto(addr417);
                        }
                        _loc2_.icon_dynaBmpSourceName = ICON_BIG_UPGRADE;
                        if(_loc11_ && Boolean(param1))
                        {
                        }
                        §§goto(addr390);
                     }
                     addr181:
                     addr186:
                     §§push(param1.isInBuildMode);
                     if(_loc12_)
                     {
                        addr185:
                        §§push(!§§pop());
                     }
                     if(§§pop())
                     {
                        if(!(_loc11_ && Boolean(param1)))
                        {
                           addr194:
                           var _loc10_:uint;
                           _loc2_.layerMode = _loc10_ = INFOLAYER_UPDATE_READY;
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              addr244:
                              §§push(_loc10_);
                              if(!(_loc11_ && Boolean(_loc3_)))
                              {
                                 if(!_loc11_)
                                 {
                                    §§push(§§pop());
                                    if(_loc12_ || Boolean(param1))
                                    {
                                       _loc5_ = §§pop();
                                       if(_loc12_ || Boolean(param1))
                                       {
                                       }
                                    }
                                    §§goto(addr245);
                                 }
                                 addr243:
                                 §§push(§§pop());
                              }
                              _loc5_ = §§pop();
                              §§goto(addr245);
                           }
                           addr240:
                           if(!_loc11_)
                           {
                              §§goto(addr243);
                           }
                           §§goto(addr244);
                        }
                        §§goto(addr245);
                     }
                     else
                     {
                        _loc2_.layerMode = _loc10_ = INFOLAYER_HARVEST_WAIT;
                     }
                     addr239:
                     §§goto(addr240);
                     §§push(_loc10_);
                  }
                  _loc2_.hideSumComponent = true;
                  if(!_loc11_)
                  {
                     §§goto(addr84);
                  }
                  else
                  {
                     addr115:
                     _loc2_.moveInMode = this.checkMoveInPhase(param1);
                     if(_loc11_ && Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr156);
               }
               _loc2_.headerText = getBuildingName(param1);
               if(_loc12_ || Boolean(this))
               {
                  §§goto(addr79);
               }
               addr99:
               return _loc2_;
            }
            _loc2_.constructionMode = this.checkConstructionPhase(param1);
            if(_loc12_)
            {
               §§goto(addr115);
            }
            if(param1.isHarvestReady)
            {
               if(!_loc11_)
               {
                  _loc2_.layerMode = _loc10_ = INFOLAYER_HARVEST_READY;
                  if(!_loc11_)
                  {
                     §§push(_loc10_);
                     if(!_loc11_)
                     {
                        if(_loc12_)
                        {
                           §§push(§§pop());
                           if(_loc12_ || Boolean(_loc2_))
                           {
                              _loc5_ = §§pop();
                              if(_loc12_)
                              {
                                 §§goto(addr156);
                              }
                           }
                        }
                     }
                     §§goto(addr244);
                  }
                  §§goto(addr240);
               }
               else
               {
                  §§goto(addr194);
               }
            }
            else
            {
               §§push(param1.upgradeReady);
               if(_loc11_ && Boolean(_loc3_))
               {
               }
               addr178:
               §§pop();
               if(!_loc11_)
               {
                  §§goto(addr181);
               }
            }
            §§goto(addr84);
         }
         §§push(§§pop());
         if(_loc12_ || Boolean(_loc2_))
         {
            if(§§pop())
            {
               if(_loc12_)
               {
                  §§goto(addr178);
               }
               §§goto(addr185);
            }
         }
         §§goto(addr186);
      }
      
      private function fillUpResidentialVo(param1:ResidentialFieldObjectVo) : FieldInfoLayerResidentialVo
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 950
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
      
      private function getDepartmentProfessionals(param1:InfrastructureBuildingFieldObjectVo) : Vector.<DepartmentProfessionalComponentVo>
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc4_:Object = null;
         var _loc5_:ConfigProfessionalSpecializationDTO = null;
         var _loc6_:ProfessionalDTO = null;
         var _loc2_:Vector.<DepartmentProfessionalComponentVo> = new Vector.<DepartmentProfessionalComponentVo>();
         var _loc3_:Vector.<ConfigProfessionalSpecializationDTO> = this._professionalProxy.getProfessionalSlotsForDepartment(param1.department[0]);
         for each(_loc5_ in _loc3_)
         {
            _loc4_ = new Object();
            _loc4_.lib = "icon_badges";
            if(!_loc12_)
            {
               _loc4_.swf = "gui_ui_emergencyDepartmentsIcons";
               if(!(_loc12_ && Boolean(_loc2_)))
               {
                  _loc4_.bmp = _loc5_.gfxId;
               }
            }
            for each(_loc6_ in this._professionalProxy.getProfessionalsByDepartment(param1.department[0]))
            {
               if(_loc6_.configSpecializationId == _loc5_.id)
               {
                  if(!_loc12_)
                  {
                     _loc4_.occ = true;
                  }
                  break;
               }
            }
            if(_loc11_)
            {
               _loc2_.push(new DepartmentProfessionalComponentVo(_loc4_));
            }
         }
         return _loc2_;
      }
      
      private function buildImageTextValueVO(param1:String, param2:Number, param3:Boolean = false) : ImageTextValueVO
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:ImageTextValueVO = new ImageTextValueVO();
         if(!_loc8_)
         {
            addr39:
            addr43:
            if(!param3)
            {
               §§push(11);
            }
            §§push(§§pop());
            if(_loc7_)
            {
               addr42:
               §§push(§§pop());
            }
            var _loc5_:* = §§pop();
            if(!_loc8_)
            {
               addr84:
               if(!param3)
               {
                  §§push(this._colorText);
                  if(_loc7_ || param3)
                  {
                     addr75:
                     §§push(§§pop());
                     if(_loc7_ || param3)
                     {
                        addr83:
                        §§push(§§pop());
                     }
                  }
               }
               var _loc6_:* = §§pop();
               if(_loc7_ || Boolean(this))
               {
                  _loc4_.visualLibName = LIB_ICON_PATH;
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     _loc4_.visualName = param1;
                     if(_loc7_ || param3)
                     {
                     }
                     addr399:
                     addr395:
                     §§push(param3);
                     if(!_loc8_)
                     {
                        addr398:
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           addr407:
                           _loc4_.valueTextLabel = LocaUtils.getThousendSeperatedNumber(Math.abs(param2));
                           if(_loc7_ || Boolean(this))
                           {
                           }
                        }
                        addr421:
                     }
                     else
                     {
                        §§push(_loc4_);
                        if(_loc7_)
                        {
                           addr476:
                           if(param2 < 0)
                           {
                              §§push("- ");
                              if(!(_loc8_ && Boolean(param2)))
                              {
                                 addr469:
                                 §§push(§§pop() + LocaUtils.getThousendSeperatedNumber(Math.abs(param2)));
                              }
                           }
                           §§pop().valueTextLabel = §§pop();
                        }
                        §§push("+ ");
                        if(!(_loc8_ && Boolean(param2)))
                        {
                           §§push(§§pop() + param2);
                           if(_loc7_ || Boolean(param2))
                           {
                              §§push(§§pop());
                              if(_loc8_ && Boolean(param1))
                              {
                              }
                           }
                           §§goto(addr476);
                        }
                        §§goto(addr469);
                     }
                     §§goto(addr477);
                  }
                  _loc4_.nameText = this._locaTextDict[param1];
                  if(!(_loc8_ && Boolean(param2)))
                  {
                     _loc4_.nameFontSize = 11;
                     if(_loc8_)
                     {
                     }
                  }
                  _loc4_.nameColor = _loc6_;
                  if(!_loc8_)
                  {
                     §§push(_loc4_);
                     if(!(_loc8_ && Boolean(this)))
                     {
                        §§goto(addr164);
                     }
                     §§push(this._colorGreen);
                     if(_loc7_)
                     {
                        §§push(§§pop());
                        if(_loc7_)
                        {
                        }
                     }
                     addr164:
                     if(param2 < 0)
                     {
                        §§push(this._colorRed);
                        if(!(_loc8_ && param3))
                        {
                           §§push(§§pop());
                        }
                     }
                     §§pop().valueColor = §§pop();
                     if(_loc8_)
                     {
                     }
                     §§goto(addr477);
                  }
                  addr242:
                  §§push(param1);
                  if(!(_loc8_ && param3))
                  {
                     §§push(ICON_PRODUCT);
                     if(!_loc8_)
                     {
                        addr253:
                        §§push(§§pop() == §§pop());
                        if(_loc7_ || Boolean(this))
                        {
                           §§push(§§pop());
                           if(!_loc8_)
                           {
                              addr264:
                              if(§§pop())
                              {
                                 addr387:
                                 if(!(_loc8_ && param3))
                                 {
                                    §§pop();
                                    if(!(_loc8_ && Boolean(param1)))
                                    {
                                       §§push(param3);
                                       if(!_loc8_)
                                       {
                                          addr283:
                                          §§push(!§§pop());
                                          if(_loc8_)
                                          {
                                          }
                                          addr359:
                                          §§push(§§pop());
                                          if(_loc7_)
                                          {
                                             addr362:
                                             if(!§§pop())
                                             {
                                                if(!_loc8_)
                                                {
                                                   §§goto(addr365);
                                                }
                                             }
                                             §§goto(addr399);
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc7_)
                                             {
                                             }
                                          }
                                          §§goto(addr399);
                                       }
                                    }
                                    addr373:
                                    §§push(param1);
                                 }
                                 §§pop();
                                 if(_loc7_ || Boolean(param2))
                                 {
                                    §§goto(addr395);
                                 }
                                 §§goto(addr399);
                              }
                              addr286:
                              if(§§pop())
                              {
                                 if(!_loc8_)
                                 {
                                    _loc4_.valueColor = this._colorText;
                                    if(!(_loc8_ && param3))
                                    {
                                       _loc4_.valueTextLabel = LocaUtils.getThousendSeperatedNumber(Math.abs(param2));
                                       if(_loc7_ || param3)
                                       {
                                          §§goto(addr164);
                                       }
                                    }
                                    §§goto(addr407);
                                 }
                                 §§goto(addr421);
                              }
                              else
                              {
                                 §§push(param1);
                                 if(_loc7_ || Boolean(this))
                                 {
                                    addr323:
                                    §§push(ICON_COIN);
                                    if(_loc7_)
                                    {
                                    }
                                    addr375:
                                    §§push(§§pop() == §§pop());
                                    if(_loc8_ && Boolean(this))
                                    {
                                    }
                                    §§goto(addr387);
                                 }
                              }
                              §§goto(addr399);
                           }
                           addr332:
                           if(§§pop())
                           {
                              if(!(_loc8_ && param3))
                              {
                                 §§pop();
                                 if(!_loc8_)
                                 {
                                    §§push(param3);
                                    if(!(_loc8_ && param3))
                                    {
                                       addr351:
                                       §§push(§§pop());
                                       if(_loc7_ || Boolean(this))
                                       {
                                       }
                                       §§goto(addr387);
                                    }
                                    §§goto(addr399);
                                 }
                                 §§goto(addr421);
                              }
                              §§goto(addr398);
                           }
                        }
                        §§goto(addr359);
                        §§push(§§pop());
                     }
                     §§push(§§pop() == §§pop());
                     if(!_loc8_)
                     {
                        §§push(§§pop());
                        if(_loc7_)
                        {
                           §§goto(addr332);
                        }
                        §§goto(addr362);
                     }
                     §§goto(addr398);
                  }
                  §§goto(addr375);
                  §§push(ICON_PRODUCT);
               }
               _loc4_.valueFontSize = _loc5_;
               if(_loc7_ || Boolean(param2))
               {
                  §§push(param1);
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§push(ICON_COIN);
                     if(!_loc8_)
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc7_)
                        {
                           §§push(§§pop());
                           if(!_loc8_)
                           {
                              if(§§pop())
                              {
                                 if(_loc7_ || Boolean(param2))
                                 {
                                    §§pop();
                                    if(_loc7_)
                                    {
                                       §§push(param3);
                                       if(_loc7_ || Boolean(this))
                                       {
                                          §§push(!§§pop());
                                          if(_loc8_ && Boolean(this))
                                          {
                                          }
                                          §§goto(addr351);
                                       }
                                    }
                                    §§goto(addr373);
                                 }
                                 §§goto(addr283);
                              }
                              §§push(§§pop());
                              if(!(_loc8_ && Boolean(param1)))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc7_)
                                    {
                                       §§pop();
                                       if(_loc7_)
                                       {
                                          §§goto(addr242);
                                       }
                                    }
                                    addr365:
                                    §§pop();
                                    if(_loc8_ && Boolean(param2))
                                    {
                                    }
                                    addr477:
                                    return _loc4_;
                                 }
                                 §§goto(addr286);
                              }
                              §§goto(addr264);
                           }
                           §§goto(addr332);
                        }
                        §§goto(addr398);
                     }
                     §§goto(addr253);
                  }
                  §§goto(addr323);
               }
               §§goto(addr399);
            }
            §§push(this._colorOutComeText);
            if(_loc7_ || param3)
            {
               §§push(§§pop());
               if(!(_loc8_ && Boolean(param1)))
               {
                  §§goto(addr83);
               }
            }
            else
            {
               §§goto(addr75);
            }
            §§goto(addr84);
         }
         §§push(13);
         if(_loc7_ || Boolean(this))
         {
            §§push(§§pop());
            if(_loc8_ && Boolean(this))
            {
            }
            §§goto(addr42);
         }
         else
         {
            §§goto(addr39);
         }
      }
      
      private function getResidentialSumVO() : ImageTextValueVO
      {
         var _loc1_:Number = NaN;
         return this.buildImageTextValueVO(ICON_COIN,_loc1_,true);
      }
      
      private function checkConstructionPhase(param1:BillboardObjectVo) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:PhaseDTO = null;
         if(!_loc5_)
         {
            §§push(param1 is CitySquareFieldObjectVo);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               if(!§§pop())
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§pop();
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        §§push(param1 is CinemaFieldObjectVo);
                        if(_loc6_ || Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr61);
                  }
               }
               if(§§pop())
               {
                  if(_loc5_)
                  {
                  }
               }
               addr61:
               var _loc3_:int = 0;
               var _loc4_:* = param1.activePhases;
               while(true)
               {
                  for each(_loc2_ in _loc4_)
                  {
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(_loc2_.config);
                        if(!_loc5_)
                        {
                           §§push(§§pop().phaseType);
                           if(_loc6_)
                           {
                              §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc6_)
                                 {
                                    §§push(§§pop());
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       addr145:
                                       if(!§§pop())
                                       {
                                          addr188:
                                          if(!_loc5_)
                                          {
                                             §§pop();
                                             if(_loc5_ && Boolean(_loc3_))
                                             {
                                             }
                                             addr154:
                                             §§push(_loc2_.config);
                                             if(_loc6_ || Boolean(_loc3_))
                                             {
                                                §§push(§§pop().phaseType);
                                                if(!(_loc5_ && Boolean(param1)))
                                                {
                                                   addr171:
                                                   §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                                                   if(!(_loc5_ && Boolean(this)))
                                                   {
                                                      addr180:
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc6_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                   }
                                                }
                                                addr210:
                                                §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(!(_loc5_ && Boolean(this)))
                                             {
                                                §§push(true);
                                                if(!(_loc5_ && Boolean(this)))
                                                {
                                                   return §§pop();
                                                }
                                             }
                                             addr216:
                                             if(§§pop())
                                             {
                                                if(!(_loc5_ && Boolean(_loc2_)))
                                                {
                                                   addr224:
                                                   §§pop();
                                                   if(_loc6_ || Boolean(this))
                                                   {
                                                      §§push(param1.isHarvestReady);
                                                      if(!(_loc5_ && Boolean(_loc2_)))
                                                      {
                                                         §§push(!§§pop());
                                                         if(_loc6_ || Boolean(this))
                                                         {
                                                         }
                                                         break;
                                                      }
                                                   }
                                                   addr259:
                                                   §§push(true);
                                                   break;
                                                }
                                             }
                                          }
                                          §§push(_loc2_.config);
                                       }
                                       §§push(§§pop());
                                       if(_loc6_)
                                       {
                                       }
                                       §§goto(addr216);
                                    }
                                    if(!§§pop())
                                    {
                                       if(_loc6_)
                                       {
                                          §§pop();
                                          if(!_loc5_)
                                          {
                                             §§goto(addr154);
                                          }
                                          §§goto(addr259);
                                       }
                                    }
                                    §§goto(addr188);
                                 }
                                 if(!§§pop())
                                 {
                                    continue;
                                 }
                                 if(_loc5_)
                                 {
                                    continue;
                                 }
                                 §§goto(addr259);
                              }
                              §§push(§§pop() == §§pop());
                              if(_loc6_)
                              {
                                 §§goto(addr216);
                              }
                              break;
                           }
                           addr133:
                           §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                           if(_loc6_)
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§goto(addr145);
                              }
                              §§goto(addr224);
                           }
                           §§goto(addr180);
                        }
                        addr209:
                        §§goto(addr210);
                        §§push(§§pop().phaseType);
                     }
                     §§push(_loc2_.config);
                     if(!_loc5_)
                     {
                        §§push(§§pop().phaseType);
                        if(_loc6_)
                        {
                           §§goto(addr133);
                        }
                        §§goto(addr171);
                     }
                     §§goto(addr209);
                  }
                  return false;
               }
               return §§pop();
            }
            §§goto(addr60);
         }
         addr60:
         false;
         return §§pop();
      }
      
      private function checkMoveInPhase(param1:BillboardObjectVo) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:PhaseDTO = null;
         for each(_loc2_ in param1.activePhases)
         {
            if(_loc6_)
            {
               §§push(_loc2_.config);
               if(!_loc5_)
               {
                  if(§§pop().phaseType != ServerPhaseTypes.CREATE_ACTIVATE)
                  {
                     continue;
                  }
                  if(_loc5_)
                  {
                     continue;
                  }
                  §§push(_loc2_.config);
               }
               if(§§pop().durationConfig.duration <= 0)
               {
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      private function getPhaseInfo(param1:BillboardObjectVo, param2:String) : TimerBarComponentVo
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:PhaseDTO = null;
         var _loc3_:TimerBarComponentVo = new TimerBarComponentVo();
         for each(_loc4_ in param1.activePhases)
         {
            §§push(_loc4_.config);
            if(_loc7_ || Boolean(param2))
            {
               §§push(§§pop().phaseType);
               if(_loc7_)
               {
                  §§push(param2);
                  if(!(_loc8_ && Boolean(this)))
                  {
                     §§push(§§pop() == §§pop());
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(_loc7_)
                        {
                           if(!§§pop())
                           {
                              if(!_loc8_)
                              {
                                 §§pop();
                                 if(_loc7_)
                                 {
                                    §§push(_loc4_.config);
                                    if(_loc7_ || Boolean(_loc3_))
                                    {
                                       §§push(§§pop().phaseType);
                                       if(_loc7_)
                                       {
                                          addr134:
                                          §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                                          if(!(_loc8_ && Boolean(param2)))
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc8_)
                                             {
                                             }
                                             addr105:
                                             §§pop();
                                             if(!(_loc8_ && Boolean(this)))
                                             {
                                                §§push(_loc4_.config);
                                                if(_loc7_)
                                                {
                                                }
                                                addr191:
                                                §§push(§§pop().phaseType);
                                             }
                                             §§push(_loc4_.expirationTime);
                                             if(_loc7_ || Boolean(_loc3_))
                                             {
                                                §§push(this._timerProxy);
                                                if(_loc7_)
                                                {
                                                   §§push(§§pop().currentTimeStamp);
                                                   if(!(_loc8_ && Boolean(this)))
                                                   {
                                                      if(§§pop() <= §§pop())
                                                      {
                                                         if(_loc7_ || Boolean(_loc3_))
                                                         {
                                                            addr227:
                                                            _loc3_.waitingForStart = true;
                                                            if(!(_loc7_ || Boolean(_loc3_)))
                                                            {
                                                               addr274:
                                                               _loc3_.targetTime = _loc4_.expirationTime;
                                                               if(!_loc8_)
                                                               {
                                                                  _loc3_.cycleLength = _loc4_.config.durationConfig.duration;
                                                                  if(_loc8_ && Boolean(_loc3_))
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         addr305:
                                                         break;
                                                      }
                                                      §§push(_loc4_.expirationTime);
                                                      addr300:
                                                      _loc3_.currentTime = this._timerProxy.currentTimeStamp;
                                                      §§goto(addr305);
                                                   }
                                                   addr243:
                                                   if(§§pop() <= §§pop())
                                                   {
                                                      continue;
                                                   }
                                                   if(!(_loc8_ && Boolean(_loc3_)))
                                                   {
                                                      _loc3_.waitingForStart = false;
                                                      if(_loc7_)
                                                      {
                                                         §§push(_loc3_);
                                                         §§push(_loc4_.expirationTime);
                                                         if(_loc7_)
                                                         {
                                                            §§push(§§pop() - _loc4_.config.durationConfig.duration);
                                                         }
                                                         §§pop().startTime = §§pop();
                                                         if(!(_loc8_ && Boolean(this)))
                                                         {
                                                            §§goto(addr274);
                                                         }
                                                      }
                                                      §§goto(addr305);
                                                   }
                                                   §§goto(addr300);
                                                }
                                                addr242:
                                                §§goto(addr243);
                                                §§push(§§pop().currentTimeStamp);
                                             }
                                             §§goto(addr242);
                                             §§push(this._timerProxy);
                                          }
                                          §§push(§§pop() == §§pop());
                                          if(!(_loc8_ && Boolean(this)))
                                          {
                                             addr183:
                                             §§push(§§pop());
                                             if(!_loc8_)
                                             {
                                                if(!§§pop())
                                                {
                                                   if(!(_loc8_ && Boolean(this)))
                                                   {
                                                      §§pop();
                                                      if(!_loc8_)
                                                      {
                                                         §§push(_loc4_.config);
                                                         if(_loc8_ && Boolean(_loc3_))
                                                         {
                                                         }
                                                         §§goto(addr191);
                                                      }
                                                      §§goto(addr227);
                                                   }
                                                }
                                                addr182:
                                                §§push(§§pop());
                                             }
                                             if(!§§pop())
                                             {
                                                if(!_loc8_)
                                                {
                                                   §§pop();
                                                   if(_loc7_)
                                                   {
                                                      §§goto(addr191);
                                                      §§push(_loc4_.config);
                                                   }
                                                   §§goto(addr305);
                                                }
                                             }
                                          }
                                       }
                                       addr175:
                                       §§push(ServerPhaseTypes.EDUCATION);
                                       if(_loc7_)
                                       {
                                          addr179:
                                          §§push(§§pop() == §§pop());
                                          if(!_loc8_)
                                          {
                                             §§goto(addr182);
                                          }
                                       }
                                    }
                                    §§push(§§pop().phaseType);
                                    if(_loc7_)
                                    {
                                       §§goto(addr175);
                                    }
                                 }
                                 addr237:
                                 continue;
                              }
                           }
                           §§push(§§pop());
                           if(_loc8_)
                           {
                           }
                           §§goto(addr183);
                        }
                        if(!§§pop())
                        {
                           if(!(_loc8_ && Boolean(param1)))
                           {
                              §§goto(addr105);
                           }
                        }
                        §§goto(addr183);
                     }
                     addr195:
                     if(!§§pop())
                     {
                        continue;
                     }
                     if(_loc7_)
                     {
                        §§goto(addr105);
                     }
                     §§goto(addr237);
                  }
                  addr194:
                  §§goto(addr195);
                  §§push(§§pop() == §§pop());
               }
               §§goto(addr194);
               §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
            }
            §§push(§§pop().phaseType);
            if(!(_loc8_ && Boolean(param1)))
            {
               §§push(ServerPhaseTypes.UPGRADE);
               if(_loc7_ || Boolean(param1))
               {
                  §§goto(addr134);
               }
               §§goto(addr179);
            }
            §§goto(addr175);
         }
         return _loc3_;
      }
      
      public function getVoForConstruction(param1:BillboardObject) : FieldInfoLayerConstructionVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(this.checkConstructionPhase(param1.billboardObjectVo))
            {
               if(_loc2_ && Boolean(param1))
               {
               }
            }
            return null;
         }
         return new FieldInfoLayerConstructionVo();
      }
      
      public function isoToStage(param1:Number, param2:Number) : Point
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:Point = null;
         §§push(IsoMath);
         §§push(§§findproperty(Pt));
         §§push(param1);
         if(!(_loc6_ && Boolean(param2)))
         {
            §§push(§§pop() + 1);
         }
         §§push(param2);
         if(_loc5_ || Boolean(param2))
         {
            §§push(§§pop() + 1);
         }
         var _loc3_:Pt = §§pop().isoToScreen(new §§pop().Pt(§§pop(),§§pop(),this.isoView.currentZoom));
         _loc4_ = this.isoView.localToGlobal(new Point(_loc3_.x,_loc3_.y));
         _loc4_.x = Math.round(_loc3_.x);
         if(_loc5_)
         {
            _loc4_.y = Math.round(_loc3_.y);
         }
         return _loc4_;
      }
      
      public function get isoView() : IsoView
      {
         return this._isoView;
      }
      
      public function set isoView(param1:IsoView) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._isoView = param1;
         }
      }
      
      private function get heatmapMediator() : SecurityGradeHeatMapMediator
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._hmMed);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     this._hmMed = facade.retrieveMediator(SecurityGradeHeatMapMediator.NAME) as SecurityGradeHeatMapMediator;
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         this._hmMed;
         return §§pop();
      }
   }
}

