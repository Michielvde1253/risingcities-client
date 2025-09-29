package net.bigpoint.cityrama.model.emergencyLayer
{
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.DepartmentProfessionalDetailInfoVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignListVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyInfoVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyZoneLayerVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalAttributeVO;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalListInfoVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProgressThresholdVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.SlotProfessionalVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.professionals.ProfessionalProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EmergencyRequirementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EmergencyLayerProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "EmergencyLayerProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "EmergencyLayerProxy";
         if(_loc2_)
         {
         }
         §§goto(addr24);
      }
      
      public static const SHOW_ZONE_LAYER:String = "SHOW_ZONE_LAYER";
      
      addr24:
      
      private var _timerProxy:TimerProxy;
      
      private var _storageProxy:LocalStorageProxy;
      
      private var _professionalProxy:ProfessionalProxy;
      
      private var _emergencyProxy:EmergencyInfoProxy;
      
      private var _playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      private var _configProxy:GameConfigProxy;
      
      public function EmergencyLayerProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            super(param1,param2);
         }
      }
      
      public static function getGfxIdByDepartment(param1:String) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(ServerTagConstants.FIRE_DEPARTMENT);
            if(_loc4_)
            {
               §§push(_loc2_);
               if(!(_loc3_ && EmergencyLayerProxy))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && EmergencyLayerProxy))
                     {
                        §§push(0);
                        if(!(_loc4_ || EmergencyLayerProxy))
                        {
                           addr164:
                        }
                     }
                     §§goto(addr169);
                  }
                  else
                  {
                     §§push(ServerTagConstants.POLICE_DEPARTMENT);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(_loc2_);
                        if(_loc4_ || EmergencyLayerProxy)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ && EmergencyLayerProxy)
                              {
                              }
                              §§goto(addr169);
                           }
                           else
                           {
                              §§push(ServerTagConstants.HOSPITAL);
                           }
                        }
                     }
                  }
                  §§goto(addr156);
               }
               §§goto(addr155);
            }
            addr155:
            if(§§pop() === §§pop())
            {
               addr156:
               §§push(2);
               if(_loc4_ || EmergencyLayerProxy)
               {
                  §§goto(addr164);
               }
               §§goto(addr169);
            }
            else
            {
               §§push(3);
            }
            addr169:
            loop0:
            while(true)
            {
               switch(§§pop())
               {
                  case 0:
                     §§push(1100001);
                     if(!(_loc3_ && _loc3_))
                     {
                        return §§pop();
                     }
                     break loop0;
                  case 1:
                     §§push(1110001);
                     if(!(_loc3_ && EmergencyLayerProxy))
                     {
                        break loop0;
                     }
                     break;
                  case 2:
                     §§push(1120001);
                     if(!(_loc3_ && _loc3_))
                     {
                        return §§pop();
                     }
                     continue;
                  default:
                     §§push(1100001);
                     if(!(_loc3_ && EmergencyLayerProxy))
                     {
                        break;
                     }
                     continue;
               }
               return §§pop();
            }
            return §§pop();
            §§push(_loc2_);
         }
         §§push(1);
         if(!_loc4_)
         {
            §§goto(addr164);
         }
         §§goto(addr169);
      }
      
      private static function buildAttributes(param1:Vector.<ProfessionalAttributeDTO>) : Vector.<ProfessionalAttributeVO>
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:ProfessionalAttributeDTO = null;
         var _loc4_:ProfessionalAttributeVO = null;
         var _loc2_:Vector.<ProfessionalAttributeVO> = new Vector.<ProfessionalAttributeVO>(0);
         for each(_loc3_ in param1)
         {
            _loc4_ = new ProfessionalAttributeVO();
            _loc4_.dto = _loc3_;
            if(_loc7_)
            {
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      public static function getPLIVOfromPDTO(param1:ProfessionalDTO) : ProfessionalListInfoVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ProfessionalListInfoVo = null;
         if(!_loc4_)
         {
            if(!param1)
            {
            }
            §§goto(addr46);
         }
         _loc2_ = new ProfessionalListInfoVo();
         if(!(_loc4_ && _loc3_))
         {
            _loc2_.profId = param1.id;
            if(_loc3_)
            {
               return _loc2_;
            }
         }
         addr46:
         return null;
      }
      
      private static function getLocalizedNameOfProfessional(param1:ProfessionalDTO) : String
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         §§push(ResourceManager.getInstance());
         §§push("rcl.professions.nameconvention");
         if(!(_loc6_ && _loc3_))
         {
            addr38:
            §§push("");
            if(!_loc6_)
            {
               §§push(§§pop() + §§pop());
            }
            §§push(§§pop().getString(§§pop(),§§pop()));
            if(!(_loc6_ && EmergencyLayerProxy))
            {
               §§push(§§pop());
            }
            var _loc2_:* = §§pop();
            if(!(_loc6_ && Boolean(param1)))
            {
               addr68:
               if(!param1.gender)
               {
                  §§push("female");
               }
               var _loc3_:String = §§pop();
               §§push(ResourceManager.getInstance());
               §§push("rcl.professions.firstnames.");
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§push(§§pop() + _loc3_);
               }
               §§push("rcl.professions.firstnames.");
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§push(§§pop() + _loc3_);
                  if(_loc7_ || EmergencyLayerProxy)
                  {
                     §§push(§§pop() + ".");
                     if(_loc7_)
                     {
                     }
                     §§goto(addr113);
                  }
               }
               addr113:
               §§push(§§pop().getString(§§pop(),§§pop()));
               if(!_loc6_)
               {
                  §§push(§§pop());
               }
               var _loc4_:* = §§pop();
               §§push(ResourceManager.getInstance());
               §§push("rcl.professions.surnames.");
               if(!_loc6_)
               {
                  §§push(§§pop() + _loc3_);
               }
               §§push("rcl.professions.surnames.");
               if(_loc7_)
               {
                  §§push(§§pop() + _loc3_);
                  if(!_loc6_)
                  {
                     §§push(§§pop() + ".");
                     if(!(_loc6_ && EmergencyLayerProxy))
                     {
                        §§push(§§pop() + param1.surname);
                     }
                  }
               }
               §§push(§§pop().getString(§§pop(),§§pop()));
               if(_loc7_)
               {
                  §§push(§§pop());
               }
               var _loc5_:* = §§pop();
               return StringUtil.substitute(_loc2_,_loc4_,_loc5_);
               §§push(§§pop() + param1.name);
            }
            §§push("male");
            if(_loc6_ && EmergencyLayerProxy)
            {
            }
            §§goto(addr68);
         }
         §§push("rcl.professions.nameconvention.fistnamelastname");
         if(_loc7_ || Boolean(_loc3_))
         {
            §§push(§§pop() + "");
         }
         §§goto(addr38);
      }
      
      private static function sortSlots(param1:ProfessionalSlotVo, param2:ProfessionalSlotVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || EmergencyLayerProxy)
         {
            §§push(param1.slotNumber);
            if(_loc3_ || EmergencyLayerProxy)
            {
               §§push(param2.slotNumber);
               if(_loc3_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc4_ && Boolean(param2))
                     {
                     }
                  }
                  else
                  {
                     §§push(param1.slotNumber);
                  }
                  §§goto(addr88);
               }
               §§goto(addr75);
            }
            addr75:
            if(§§pop() < §§pop())
            {
               if(_loc3_)
               {
                  §§push(-1);
                  if(_loc3_ || EmergencyLayerProxy)
                  {
                     §§goto(addr86);
                  }
               }
               §§goto(addr88);
            }
            addr88:
            return 0;
            §§push(param2.slotNumber);
         }
         §§push(1);
         if(_loc3_ || EmergencyLayerProxy)
         {
            return §§pop();
         }
         addr86:
         return §§pop();
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            facade.registerProxy(new EmergencyInfoProxy(EmergencyInfoProxy.NAME));
            if(!_loc1_)
            {
               this._emergencyProxy = facade.retrieveProxy(EmergencyInfoProxy.NAME) as EmergencyInfoProxy;
               if(_loc1_)
               {
               }
               §§goto(addr66);
            }
            addr56:
            this._storageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
            if(!_loc1_)
            {
               addr66:
               this._professionalProxy = facade.retrieveProxy(ProfessionalProxy.NAME) as ProfessionalProxy;
               if(_loc2_ || Boolean(this))
               {
                  addr88:
                  this._playfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                  if(_loc2_ || _loc1_)
                  {
                     addr103:
                     this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                  }
               }
               return;
            }
            §§goto(addr88);
         }
         this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         if(!(_loc1_ && Boolean(this)))
         {
            §§goto(addr56);
         }
         §§goto(addr103);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            facade.removeProxy(EmergencyInfoProxy.NAME);
         }
      }
      
      public function getEmergencyZoneLayerVo(param1:BillboardObjectVo) : EmergencyZoneLayerVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:EmergencyInfoVo = null;
         var _loc2_:Object = new Object();
         if(_loc4_)
         {
            if(param1)
            {
               if(_loc5_)
               {
               }
               addr29:
               _loc3_ = this._emergencyProxy.getEmergencyInfo(param1);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  _loc2_.flavour = ResourceManager.getInstance().getString(String("rcl.emergencies.selection"),String("rcl.emergencies.selection." + _loc3_.emergencyDTO.config.locaId));
                  if(!_loc5_)
                  {
                     _loc2_.reqPolice = _loc3_.requiredPoliceGrade;
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        _loc2_.reqFire = _loc3_.requiredFireGrade;
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           _loc2_.reqHospital = _loc3_.requiredHospitalGrade;
                           if(!_loc5_)
                           {
                              _loc2_.police = _loc3_.currentPoliceGrade;
                              if(_loc5_)
                              {
                              }
                              addr164:
                              _loc2_.emergencyImage = "emergency_big";
                              if(_loc5_)
                              {
                              }
                              addr185:
                              _loc2_.timer = this.getEmergencyTimerVo(_loc3_);
                              if(_loc4_ || Boolean(_loc2_))
                              {
                              }
                           }
                        }
                        _loc2_.fire = _loc3_.currentFireGrade;
                        if(_loc5_ && Boolean(param1))
                        {
                        }
                        addr123:
                        _loc2_.max = _loc3_.maxSuccessPercent;
                        if(_loc4_)
                        {
                           _loc2_.buildingLib = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(param1.configPlayfieldItemVo);
                           if(_loc4_)
                           {
                              _loc2_.buildingImage = "FieldItem_" + param1.configPlayfieldItemVo.gfxId + "_small";
                              if(_loc5_ && Boolean(_loc3_))
                              {
                              }
                              §§goto(addr185);
                           }
                           _loc2_.emergencyLib = _loc3_.emergencyDTO.config.gfxId.toString() + "_layer_renderings";
                           if(!_loc5_)
                           {
                              §§goto(addr164);
                           }
                        }
                     }
                     _loc2_.hospital = _loc3_.currentHospitalGrade;
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§goto(addr123);
                     }
                     §§goto(addr164);
                  }
                  _loc2_.emergencySWF = _loc3_.emergencyDTO.config.gfxId.toString();
                  if(_loc4_)
                  {
                     §§goto(addr164);
                  }
               }
               _loc2_.show = _loc3_.showZoneLayer;
            }
            §§goto(addr201);
         }
         if(param1.hasEmergency())
         {
            §§goto(addr29);
         }
         addr201:
         return new EmergencyZoneLayerVo(_loc2_);
      }
      
      public function getEmergencyAssignVo(param1:BillboardObjectVo, param2:Boolean = false) : EmergencyAssignVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:EmergencyInfoVo = this._emergencyProxy.getEmergencyInfo(param1,param2);
         var _loc4_:Object = new Object();
         _loc4_.flavour = ResourceManager.getInstance().getString(String("rcl.emergencies.selection"),String("rcl.emergencies.selection." + _loc3_.emergencyDTO.config.locaId));
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            _loc4_.max = _loc3_.maxSuccessPercent;
            if(_loc6_ && Boolean(this))
            {
            }
            addr86:
            _loc4_.renderImg = "emergency_small";
            if(!_loc6_)
            {
               _loc4_.renderSwf = _loc3_.emergencyDTO.config.gfxId.toString();
               if(!(_loc6_ && Boolean(param1)))
               {
                  addr105:
                  _loc4_.rewardGfx = _loc3_.currentReward.gfxId;
                  if(_loc6_ && Boolean(_loc3_))
                  {
                  }
                  addr153:
                  _loc4_.timer = this.getEmergencyTimerVo(_loc3_);
                  if(_loc5_)
                  {
                  }
                  §§goto(addr165);
               }
               _loc4_.rewardLoca = _loc3_.currentReward.localeId;
               if(_loc5_ || Boolean(param1))
               {
                  _loc4_.rewardAmount = _loc3_.currentRewardAmount;
                  if(!_loc6_)
                  {
                     this.addThresholdVos(_loc4_,_loc3_);
                     §§goto(addr135);
                  }
               }
               §§goto(addr153);
            }
            _loc4_.slots = this.getSlots(_loc3_);
            §§goto(addr153);
         }
         _loc4_.poss = _loc3_.currentSuccessPercent;
         if(_loc5_ || Boolean(this))
         {
            _loc4_.renderLib = _loc3_.emergencyDTO.config.gfxId + "_layer_renderings";
            if(_loc5_)
            {
               §§goto(addr86);
            }
            addr135:
            if(_loc5_ || Boolean(_loc3_))
            {
            }
            addr165:
            return new EmergencyAssignVo(_loc4_);
         }
         §§goto(addr105);
      }
      
      private function addThresholdVos(param1:Object, param2:EmergencyInfoVo) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc5_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc6_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc3_:ProgressThresholdVo = new ProgressThresholdVo();
         var _loc4_:Vector.<Number> = new Vector.<Number>();
         for each(_loc5_ in param2.rewardAmountThresholds)
         {
            if(!_loc10_)
            {
               _loc4_.push(_loc5_.threshold);
            }
         }
         if(!(_loc10_ && Boolean(param1)))
         {
            _loc3_.thresholds = _loc4_;
            if(!(_loc10_ && Boolean(this)))
            {
               _loc3_.progress = param2.efficiencyPercent;
               if(!(_loc10_ && Boolean(param1)))
               {
                  _loc3_.maxValue = param2.efficiencyMaxPoints;
                  if(_loc9_ || Boolean(param2))
                  {
                  }
               }
            }
            §§goto(addr101);
         }
         param1.effVo = _loc3_;
         addr101:
         _loc3_ = new ProgressThresholdVo();
         _loc4_ = new Vector.<Number>();
         if(!(_loc10_ && Boolean(this)))
         {
            var _loc7_:int = 0;
            if(_loc9_)
            {
               for each(_loc6_ in param2.rewardTypeThresholds)
               {
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     _loc4_.push(_loc6_.threshold);
                  }
               }
            }
            if(!_loc10_)
            {
               _loc3_.thresholds = _loc4_;
               if(!(_loc10_ && Boolean(param2)))
               {
                  _loc3_.progress = param2.luckPercent;
                  if(!_loc10_)
                  {
                     _loc3_.maxValue = param2.luckMaxPoints;
                     if(_loc10_)
                     {
                     }
                     §§goto(addr182);
                  }
               }
            }
         }
         param1.luckVo = _loc3_;
         addr182:
      }
      
      public function getSlotProfessionalIdsForServer(param1:BillboardObjectVo) : Vector.<Object>
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc4_:Object = null;
         var _loc5_:SlotProfessionalVo = null;
         var _loc2_:EmergencyInfoVo = this._emergencyProxy.getEmergencyInfo(param1);
         var _loc3_:Vector.<Object> = new Vector.<Object>();
         for each(_loc5_ in _loc2_.slotVector)
         {
            if(_loc5_.professional)
            {
               _loc4_ = new Object();
               _loc4_.sid = _loc5_.slotNo;
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  _loc4_.pid = _loc5_.professional.id;
                  if(_loc8_)
                  {
                     continue;
                  }
               }
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public function getActiveSlotProfessionals(param1:BillboardObjectVo) : Vector.<SlotProfessionalVo>
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:SlotProfessionalVo = null;
         var _loc2_:EmergencyInfoVo = this._emergencyProxy.getEmergencyInfo(param1);
         var _loc3_:Vector.<SlotProfessionalVo> = new Vector.<SlotProfessionalVo>();
         for each(_loc4_ in _loc2_.slotVector)
         {
            if(_loc4_.professional)
            {
               if(_loc7_)
               {
                  _loc3_.push(_loc4_);
               }
            }
         }
         return _loc3_;
      }
      
      public function getEmergencyAssignListVo(param1:BillboardObjectVo, param2:int) : EmergencyAssignListVo
      {
         var _loc3_:EmergencyAssignVo = this.getEmergencyAssignVo(param1);
         return new EmergencyAssignListVo(_loc3_,this.getProfessionalListInfoVo(param1,param2),param2);
      }
      
      public function showZoneLayer(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && param1))
         {
            this._storageProxy.userdata.showEmergencyZoneLayer = param1;
         }
      }
      
      public function assignProfToSlot(param1:BillboardObjectVo, param2:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._emergencyProxy.assignProfessionalToSlot(param1,param2);
         }
      }
      
      public function assignTemporaryProfToSlot(param1:BillboardObjectVo, param2:int, param3:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(param2)))
         {
            this._emergencyProxy.assignTemporaryProfessionalToSlot(param1,param2,param3);
         }
      }
      
      public function removeProfFromSlot(param1:BillboardObjectVo, param2:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            this._emergencyProxy.removeProfessionalFromSlot(param1,param2);
         }
      }
      
      public function removeTemporaryProfessionals(param1:BillboardObjectVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._emergencyProxy.removeTemporaryProfessionals(param1);
         }
      }
      
      public function removeEmergencyInfo(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._emergencyProxy.removeEmergency(param1);
         }
      }
      
      public function getDepartmentProfessionalDetailVoById(param1:Number) : DepartmentProfessionalDetailInfoVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:DepartmentProfessionalDetailInfoVo = new DepartmentProfessionalDetailInfoVo();
         if(_loc3_)
         {
            this.professionalBuilder(_loc2_,param1);
         }
         return _loc2_;
      }
      
      public function professionalBuilder(param1:DepartmentProfessionalDetailInfoVo, param2:Number) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:ProfessionalDTO = this._professionalProxy.getProfessionalById(param2);
         if(_loc4_)
         {
            param1.dto = _loc3_;
            if(!_loc5_)
            {
               param1.attributes = buildAttributes(_loc3_.attributes);
               if(_loc4_ || Boolean(this))
               {
                  param1.setLevelsConfig(this._configProxy.config.configProfessionalLevel);
                  if(_loc5_ && Boolean(_loc3_))
                  {
                  }
               }
               addr72:
               param1.name = getLocalizedNameOfProfessional(_loc3_);
            }
            §§goto(addr77);
         }
         param1.dismissIsUnlocked = this.dismissIsUnlocked();
         if(_loc4_)
         {
            §§goto(addr72);
         }
         addr77:
      }
      
      private function dismissIsUnlocked() : Boolean
      {
         return this._playfieldObjectsProxy.getAcademyList().length > 0;
      }
      
      private function getProfessionalListInfoVo(param1:BillboardObjectVo, param2:int) : Vector.<ProfessionalListInfoVo>
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc5_:ConfigGoodDTO = null;
         var _loc6_:ProfessionalDTO = null;
         var _loc7_:String = null;
         var _loc8_:ProfessionalListInfoVo = null;
         var _loc3_:EmergencyInfoVo = this._emergencyProxy.getEmergencyInfo(param1);
         var _loc4_:Vector.<ProfessionalListInfoVo> = new Vector.<ProfessionalListInfoVo>();
         if(_loc12_)
         {
            if(!_loc3_.possibleProfessionals.length)
            {
            }
            §§goto(addr419);
         }
         for each(_loc6_ in _loc3_.possibleProfessionals)
         {
            if(_loc6_.gender)
            {
               if(!(_loc13_ && Boolean(this)))
               {
                  §§push("male");
                  if(_loc12_)
                  {
                  }
               }
               addr73:
               _loc8_ = new ProfessionalListInfoVo();
               _loc8_.name = getLocalizedNameOfProfessional(_loc6_);
               if(!_loc13_)
               {
                  _loc8_.department = _loc6_.configSpecialisation.department;
                  if(!_loc13_)
                  {
                     _loc8_.specialisationRank = _loc6_.configSpecialisation.rank;
                     if(!(_loc13_ && Boolean(param1)))
                     {
                        _loc8_.specialisationId = _loc6_.configSpecialisation.id;
                        if(!_loc13_)
                        {
                           _loc8_.specialisationLocaId = _loc6_.configSpecialisation.locaId;
                           if(_loc12_)
                           {
                           }
                           addr140:
                           _loc8_.profId = _loc6_.id;
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              _loc8_.step = 0;
                              if(_loc12_)
                              {
                              }
                           }
                           addr330:
                           _loc8_.luck = this._emergencyProxy.calculateTempAttribute(_loc3_,_loc6_,ServerProfessionalConstants.ATTRIBUTE_LUCK);
                           if(_loc12_)
                           {
                           }
                           addr360:
                           _loc5_ = this._emergencyProxy.calculateTempReward(_loc3_,_loc6_);
                           if(_loc12_ || Boolean(this))
                           {
                              _loc8_.rewardGfxId = _loc5_.gfxId;
                              if(!_loc13_)
                              {
                                 _loc8_.rewardLocaId = _loc5_.localeId;
                                 if(!(_loc13_ && Boolean(param1)))
                                 {
                                    _loc8_.rewardAmount = this._emergencyProxy.calculateTempRewardAmount(_loc3_,_loc6_);
                                    if(!(_loc12_ || Boolean(_loc3_)))
                                    {
                                       continue;
                                    }
                                 }
                              }
                           }
                           _loc4_.push(_loc8_);
                           continue;
                        }
                        addr280:
                        §§push(_loc8_);
                        §§push("gui_professionals_");
                        if(!(_loc13_ && Boolean(this)))
                        {
                           §§push(§§pop() + _loc7_);
                        }
                        §§pop().picLib = §§pop();
                        if(_loc12_ || Boolean(param1))
                        {
                           §§push(_loc8_);
                           §§push("small_");
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              §§push(§§pop() + _loc6_.gfxId);
                           }
                           §§pop().picImage = §§pop();
                           if(!(_loc13_ && Boolean(this)))
                           {
                              addr319:
                              _loc8_.efficiency = this._emergencyProxy.calculateTempAttribute(_loc3_,_loc6_,ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY);
                              if(_loc12_)
                              {
                                 §§goto(addr330);
                              }
                           }
                        }
                        _loc8_.successChance = this._emergencyProxy.calculateTempSuccessRate(_loc3_,_loc6_,param2);
                        §§goto(addr360);
                        addr185:
                     }
                     _loc8_.specialisationGfxId = _loc6_.configSpecialisation.gfxId;
                     if(_loc12_ || Boolean(param1))
                     {
                        _loc8_.operationsLeft = _loc6_.lifetime;
                        if(_loc12_ || Boolean(param2))
                        {
                           §§goto(addr140);
                        }
                        §§goto(addr185);
                     }
                  }
                  var _loc11_:* = _loc6_.configSpecialisation.department;
                  if(_loc12_)
                  {
                     §§push(ServerTagConstants.FIRE_DEPARTMENT);
                     if(!_loc13_)
                     {
                        §§push(_loc11_);
                        if(!_loc13_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc13_ && Boolean(param2)))
                              {
                                 §§push(0);
                                 if(_loc12_ || Boolean(param1))
                                 {
                                 }
                              }
                              else
                              {
                                 addr250:
                                 §§push(1);
                                 if(_loc12_ || Boolean(_loc3_))
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerTagConstants.POLICE_DEPARTMENT);
                              if(_loc12_ || Boolean(param2))
                              {
                              }
                              addr261:
                              §§push(_loc11_);
                           }
                           addr276:
                           switch(§§pop())
                           {
                              case 0:
                                 _loc8_.securityGrade = _loc3_.currentFireGrade;
                                 if(_loc12_)
                                 {
                                    §§goto(addr280);
                                 }
                                 §§goto(addr319);
                              case 1:
                                 _loc8_.securityGrade = _loc3_.currentPoliceGrade;
                                 if(_loc12_)
                                 {
                                 }
                                 §§goto(addr280);
                              case 2:
                                 _loc8_.securityGrade = _loc3_.currentHospitalGrade;
                                 if(_loc12_ || Boolean(param1))
                                 {
                                    §§goto(addr280);
                                 }
                                 break;
                              default:
                                 §§goto(addr280);
                           }
                           §§goto(addr140);
                        }
                        addr262:
                        if(§§pop() !== §§pop())
                        {
                           §§push(3);
                        }
                        §§goto(addr276);
                     }
                     §§push(_loc11_);
                     if(!(_loc13_ && Boolean(param2)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc12_ || Boolean(_loc3_))
                           {
                              §§goto(addr250);
                           }
                           §§goto(addr276);
                        }
                        else
                        {
                           §§goto(addr261);
                           §§push(ServerTagConstants.HOSPITAL);
                        }
                     }
                     §§goto(addr262);
                  }
                  §§push(2);
                  if(_loc12_ || Boolean(this))
                  {
                  }
                  §§goto(addr276);
               }
               _loc8_.goofiness = this._emergencyProxy.calculateTempAttribute(_loc3_,_loc6_,ServerProfessionalConstants.ATTRIBUTE_GOOFINESS);
               if(_loc12_)
               {
                  §§goto(addr280);
               }
               §§goto(addr140);
            }
            else
            {
               §§push("female");
            }
            _loc7_ = §§pop();
            §§goto(addr73);
         }
         addr419:
         return _loc4_;
      }
      
      private function getEmergencyTimerVo(param1:EmergencyInfoVo = null) : TimerBarComponentVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:TimerBarComponentVo = new TimerBarComponentVo();
         if(_loc4_ || Boolean(this))
         {
            if(param1)
            {
               if(_loc4_)
               {
                  §§push(_loc2_);
                  §§push(param1.emergencyDTO.endTime);
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() - param1.emergencyDTO.config.lifetime);
                  }
                  §§pop().startTime = §§pop();
                  if(!_loc3_)
                  {
                     _loc2_.cycleLength = param1.emergencyDTO.config.lifetime;
                     if(_loc4_)
                     {
                     }
                     addr91:
                     _loc2_.currentTime = this._timerProxy.currentTimeStamp;
                  }
               }
            }
            §§goto(addr96);
         }
         §§push(_loc2_);
         §§push(_loc2_.startTime);
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(§§pop() + _loc2_.cycleLength);
         }
         §§pop().targetTime = §§pop();
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr91);
         }
         addr96:
         return _loc2_;
      }
      
      private function getSlots(param1:EmergencyInfoVo) : Vector.<ProfessionalSlotVo>
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc3_:Object = null;
         var _loc4_:EmergencyRequirementDTO = null;
         var _loc5_:ProfessionalDTO = null;
         var _loc6_:SlotProfessionalVo = null;
         var _loc7_:* = null;
         var _loc8_:* = null;
         var _loc9_:* = null;
         var _loc10_:* = null;
         var _loc2_:Vector.<ProfessionalSlotVo> = new Vector.<ProfessionalSlotVo>();
         if(!_loc15_)
         {
            if(!param1)
            {
            }
            §§goto(addr689);
         }
         for each(_loc4_ in param1.emergencyDTO.config.emergencyRequirements)
         {
            _loc3_ = new Object();
            if(!(_loc15_ && Boolean(param1)))
            {
               _loc3_.reqDep = _loc4_.configSpecialization.department;
               if(_loc16_)
               {
                  _loc3_.reqSpec = _loc4_.configSpecialization.rank;
                  if(!_loc15_)
                  {
                     _loc3_.reqSpecGfx = _loc4_.configSpecialization.gfxId;
                     if(!(_loc15_ && Boolean(this)))
                     {
                        _loc3_.reqSpecLoca = _loc4_.configSpecialization.locaId;
                        if(!(_loc15_ && Boolean(_loc3_)))
                        {
                           _loc3_.reqSpecId = _loc4_.configSpecialization.id;
                           if(_loc15_ && Boolean(this))
                           {
                           }
                        }
                        addr237:
                        addr238:
                        for each(_loc6_ in param1.slotVector)
                        {
                           _loc5_ = null;
                           if(!(_loc15_ && Boolean(param1)))
                           {
                              if(_loc6_.slotNo != _loc4_.slotNumber)
                              {
                                 continue;
                              }
                           }
                           _loc5_ = _loc6_.professional;
                        }
                        if(!_loc15_)
                        {
                           if(!_loc5_)
                           {
                              _loc2_.push(new ProfessionalSlotVo(_loc3_));
                              continue;
                           }
                           if(_loc16_)
                           {
                              _loc3_.profDep = _loc5_.configSpecialisation.department;
                              if(!_loc15_)
                              {
                                 _loc3_.profSpec = _loc5_.configSpecialisation.rank;
                                 if(!_loc15_)
                                 {
                                    _loc3_.profSpecGfx = _loc5_.configSpecialisation.gfxId;
                                    if(!_loc15_)
                                    {
                                       _loc3_.proSpecId = _loc5_.configSpecialisation.id;
                                       if(_loc16_ || Boolean(param1))
                                       {
                                          _loc3_.profSpecLoca = _loc5_.configSpecialisation.locaId;
                                          if(_loc16_ || Boolean(_loc2_))
                                          {
                                             §§push(_loc5_.gender);
                                             if(_loc16_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!_loc16_)
                                                   {
                                                      continue;
                                                   }
                                                }
                                                else
                                                {
                                                   §§push("female");
                                                }
                                                addr349:
                                                §§push(§§pop());
                                                if(!_loc15_)
                                                {
                                                   _loc7_ = §§pop();
                                                   if(_loc16_)
                                                   {
                                                      _loc3_.lib = "gui_professionals_" + _loc7_;
                                                      if(_loc15_)
                                                      {
                                                      }
                                                      addr416:
                                                      §§push(ResourceManager.getInstance());
                                                      if(_loc16_ || Boolean(this))
                                                      {
                                                         §§push("rcl.professions.firstnames.");
                                                         if(_loc16_ || Boolean(_loc2_))
                                                         {
                                                            addr507:
                                                            addr433:
                                                            §§push(_loc7_);
                                                            if(!(_loc15_ && Boolean(this)))
                                                            {
                                                               §§push(§§pop() + §§pop());
                                                               if(_loc15_)
                                                               {
                                                               }
                                                               addr505:
                                                               §§push(_loc7_);
                                                            }
                                                            §§push(§§pop() + §§pop());
                                                            §§push("rcl.professions.surnames.");
                                                            if(!_loc15_)
                                                            {
                                                               addr511:
                                                               §§push(§§pop() + _loc7_);
                                                               if(_loc16_ || Boolean(_loc3_))
                                                               {
                                                                  addr520:
                                                                  addr519:
                                                                  §§push(§§pop() + ".");
                                                                  if(_loc16_)
                                                                  {
                                                                  }
                                                                  addr526:
                                                                  §§push(§§pop().getString(§§pop(),§§pop()));
                                                                  if(_loc16_)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(!(_loc15_ && Boolean(_loc2_)))
                                                                     {
                                                                        addr537:
                                                                        _loc10_ = §§pop();
                                                                        if(_loc16_)
                                                                        {
                                                                           _loc3_.name = StringUtil.substitute(_loc8_,_loc9_,_loc10_);
                                                                           if(_loc15_ && Boolean(_loc3_))
                                                                           {
                                                                              continue;
                                                                           }
                                                                           _loc3_.id = _loc5_.id;
                                                                           if(_loc15_)
                                                                           {
                                                                              continue;
                                                                           }
                                                                           §§push(_loc5_.configSpecialisation.department);
                                                                        }
                                                                        continue;
                                                                     }
                                                                  }
                                                                  var _loc13_:* = §§pop();
                                                                  if(!_loc15_)
                                                                  {
                                                                     §§push(ServerTagConstants.FIRE_DEPARTMENT);
                                                                     if(!(_loc15_ && Boolean(_loc2_)))
                                                                     {
                                                                        §§push(_loc13_);
                                                                        if(_loc16_)
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc16_ || Boolean(_loc3_))
                                                                              {
                                                                                 §§push(0);
                                                                                 if(_loc15_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              addr645:
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(ServerTagConstants.POLICE_DEPARTMENT);
                                                                              if(_loc16_)
                                                                              {
                                                                                 §§push(_loc13_);
                                                                                 if(!_loc15_)
                                                                                 {
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(_loc15_ && Boolean(param1))
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(ServerTagConstants.HOSPITAL);
                                                                                    }
                                                                                    addr650:
                                                                                    §§push(2);
                                                                                    if(!_loc15_)
                                                                                    {
                                                                                       addr653:
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr658:
                                                                        }
                                                                        addr649:
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           §§goto(addr650);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(3);
                                                                        }
                                                                        §§goto(addr658);
                                                                     }
                                                                     §§goto(addr649);
                                                                     §§push(_loc13_);
                                                                  }
                                                                  §§push(1);
                                                                  if(_loc16_)
                                                                  {
                                                                     §§goto(addr645);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr653);
                                                                  }
                                                               }
                                                            }
                                                            addr525:
                                                            §§goto(addr526);
                                                            §§push(§§pop() + _loc5_.surname);
                                                         }
                                                         §§push("rcl.professions.firstnames.");
                                                         if(_loc16_ || Boolean(_loc3_))
                                                         {
                                                            §§push(_loc7_);
                                                            if(_loc16_)
                                                            {
                                                               §§push(§§pop() + §§pop());
                                                               if(_loc16_)
                                                               {
                                                                  §§push(".");
                                                                  if(_loc16_)
                                                                  {
                                                                     addr461:
                                                                     §§push(§§pop() + §§pop());
                                                                     if(_loc15_)
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr520);
                                                            }
                                                            §§goto(addr511);
                                                         }
                                                         §§push(_loc5_.name);
                                                         if(_loc16_ || Boolean(param1))
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(!(_loc15_ && Boolean(this)))
                                                            {
                                                               §§push(§§pop().getString(§§pop(),§§pop()));
                                                               if(!_loc15_)
                                                               {
                                                                  addr484:
                                                                  §§push(§§pop());
                                                                  if(_loc16_)
                                                                  {
                                                                  }
                                                                  §§goto(addr520);
                                                               }
                                                               §§goto(addr537);
                                                            }
                                                            §§goto(addr519);
                                                         }
                                                         §§goto(addr525);
                                                      }
                                                      §§push("rcl.professions.surnames.");
                                                      if(!(_loc15_ && Boolean(this)))
                                                      {
                                                         §§goto(addr505);
                                                      }
                                                      §§goto(addr507);
                                                   }
                                                }
                                                _loc9_ = §§pop();
                                                if(_loc15_ && Boolean(param1))
                                                {
                                                   continue;
                                                }
                                             }
                                             switch(§§pop())
                                             {
                                                case 0:
                                                   _loc3_.secGrade = param1.currentFireGrade;
                                                   if(!_loc15_)
                                                   {
                                                      break;
                                                   }
                                                   continue;
                                                case 1:
                                                   _loc3_.secGrade = param1.currentPoliceGrade;
                                                   if(!(_loc15_ && Boolean(_loc3_)))
                                                   {
                                                      break;
                                                   }
                                                   continue;
                                                case 2:
                                                   _loc3_.secGrade = param1.currentHospitalGrade;
                                                   if(_loc15_ && Boolean(_loc3_))
                                                   {
                                                   }
                                             }
                                             _loc2_.push(new ProfessionalSlotVo(_loc3_,false));
                                             addr662:
                                             if(_loc15_)
                                             {
                                                continue;
                                             }
                                             §§goto(addr537);
                                          }
                                          addr370:
                                          §§push(ResourceManager.getInstance());
                                          if(_loc16_)
                                          {
                                             §§push("rcl.professions.nameconvention");
                                             if(!_loc15_)
                                             {
                                                §§push("");
                                                if(!(_loc15_ && Boolean(param1)))
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc15_)
                                                   {
                                                      §§push("rcl.professions.nameconvention.fistnamelastname");
                                                      if(!_loc15_)
                                                      {
                                                         §§push("");
                                                         if(!_loc15_)
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(!(_loc15_ && Boolean(param1)))
                                                            {
                                                               §§push(§§pop().getString(§§pop(),§§pop()));
                                                               if(_loc16_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc16_ || Boolean(param1))
                                                                  {
                                                                     _loc8_ = §§pop();
                                                                     if(!_loc15_)
                                                                     {
                                                                        §§goto(addr416);
                                                                     }
                                                                  }
                                                                  §§goto(addr484);
                                                               }
                                                               §§goto(addr520);
                                                            }
                                                         }
                                                         §§goto(addr461);
                                                      }
                                                      §§goto(addr507);
                                                   }
                                                }
                                                §§goto(addr520);
                                             }
                                             §§goto(addr433);
                                          }
                                          §§goto(addr416);
                                       }
                                    }
                                    §§goto(addr662);
                                 }
                                 _loc3_.img = "small_" + _loc5_.gfxId;
                                 if(_loc16_)
                                 {
                                    §§goto(addr370);
                                 }
                                 §§goto(addr416);
                              }
                           }
                           §§goto(addr416);
                           §§push(ResourceManager.getInstance());
                        }
                        §§push("male");
                        if(_loc16_ || Boolean(_loc3_))
                        {
                        }
                        §§goto(addr349);
                     }
                  }
               }
               addr164:
               §§goto(addr237);
            }
            _loc3_.slotNr = _loc4_.slotNumber;
            if(_loc16_)
            {
               _loc13_ = _loc4_.configSpecialization.department;
               if(!_loc15_)
               {
                  §§push(ServerTagConstants.FIRE_DEPARTMENT);
                  if(!_loc15_)
                  {
                     §§push(_loc13_);
                     if(!(_loc15_ && Boolean(_loc3_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc15_)
                           {
                              addr217:
                              §§push(1);
                              if(_loc16_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerTagConstants.POLICE_DEPARTMENT);
                           if(!(_loc15_ && Boolean(param1)))
                           {
                              §§push(_loc13_);
                              if(_loc15_ && Boolean(this))
                              {
                              }
                              addr224:
                              if(§§pop() === §§pop())
                              {
                                 addr225:
                                 §§push(2);
                                 if(!_loc15_)
                                 {
                                    addr228:
                                 }
                              }
                              else
                              {
                                 §§push(3);
                              }
                           }
                        }
                        addr233:
                        if(_loc16_)
                        {
                           switch(§§pop())
                           {
                              case 0:
                                 _loc3_.reqSecGrade = param1.requiredFireGrade;
                                 if(!(_loc15_ && Boolean(_loc2_)))
                                 {
                                    break;
                                 }
                                 §§goto(addr164);
                                 break;
                              case 1:
                                 _loc3_.reqSecGrade = param1.requiredPoliceGrade;
                                 if(_loc16_)
                                 {
                                 }
                                 break;
                              case 2:
                                 _loc3_.reqSecGrade = param1.requiredHospitalGrade;
                                 if(!(_loc15_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr164);
                                 }
                           }
                        }
                        §§goto(addr238);
                     }
                     if(§§pop() === §§pop())
                     {
                        if(!_loc15_)
                        {
                           §§goto(addr217);
                        }
                        §§goto(addr233);
                     }
                     else
                     {
                        §§push(ServerTagConstants.HOSPITAL);
                     }
                     §§goto(addr225);
                  }
                  §§goto(addr224);
                  §§push(_loc13_);
               }
               §§push(0);
               if(_loc15_ && Boolean(this))
               {
                  §§goto(addr228);
               }
               §§goto(addr233);
            }
            §§goto(addr237);
         }
         if(_loc16_)
         {
            §§goto(addr689);
         }
         addr689:
         _loc2_.sort(sortSlots);
         return _loc2_;
      }
   }
}

