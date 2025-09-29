package net.bigpoint.cityrama.model.schoolBook
{
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.ServerBalanceParameterConstants;
   import net.bigpoint.cityrama.model.departmentBook.vo.DepartmentThresholdBarVo;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.DepartmentDetailViewVo;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.professionals.ProfessionalProxy;
   import net.bigpoint.cityrama.model.schoolBook.vo.EducationAttributeVo;
   import net.bigpoint.cityrama.model.schoolBook.vo.SchoolBookDepartmentVo;
   import net.bigpoint.cityrama.model.schoolBook.vo.SchoolBookVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEducationStepDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EducationPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalTraitDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.schoolBook.CharacteristicsEntryVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SchoolBookProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "SchoolBookProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "SchoolBookProxy";
      }
      
      private var _academyFieldObject:AcademyFieldObject;
      
      private var _configProxy:GameConfigProxy;
      
      private var _playfieldObjProxy:PlayfieldObjectsProxy;
      
      private var _goodStockProxy:PlayerGoodsStockProxy;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      public function SchoolBookProxy(param1:Object = null)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super(NAME,param1);
         }
      }
      
      private static function buildTraits(param1:ProfessionalDTO) : Vector.<CharacteristicsEntryVo>
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc3_:ProfessionalTraitDTO = null;
         var _loc4_:* = false;
         var _loc5_:CharacteristicsEntryVo = null;
         var _loc6_:String = null;
         var _loc2_:Vector.<CharacteristicsEntryVo> = new Vector.<CharacteristicsEntryVo>(0);
         for each(_loc3_ in param1.traits)
         {
            if(_loc11_)
            {
               §§push(false);
               if(!_loc12_)
               {
                  _loc4_ = §§pop();
                  if(!(_loc12_ && Boolean(_loc2_)))
                  {
                     addr130:
                     §§push(0);
                     if(_loc11_)
                     {
                        var _loc9_:* = §§pop();
                        if(!(_loc12_ && Boolean(param1)))
                        {
                           for each(_loc5_ in _loc2_)
                           {
                              if(_loc5_.localeId == _loc3_.config.localeid)
                              {
                                 if(!_loc12_)
                                 {
                                    §§push(_loc5_);
                                    §§push(_loc5_.amountSum);
                                    if(!_loc12_)
                                    {
                                       §§push(_loc3_.config.value);
                                       if(_loc11_ || Boolean(_loc3_))
                                       {
                                          §§push(§§pop() * _loc3_.stacks);
                                       }
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§pop().amountSum = §§pop();
                                    if(_loc12_)
                                    {
                                       continue;
                                    }
                                 }
                                 _loc4_ = true;
                              }
                           }
                        }
                        if(_loc11_)
                        {
                           §§push(_loc4_);
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc11_ || Boolean(_loc3_))
                        {
                        }
                     }
                     else
                     {
                        §§push("female");
                     }
                     _loc6_ = §§pop();
                     if(_loc12_)
                     {
                        continue;
                     }
                  }
                  _loc2_.push(new CharacteristicsEntryVo(_loc3_.config.localeid,_loc3_.config.value * _loc3_.stacks,_loc6_));
                  continue;
               }
               if(§§pop())
               {
                  continue;
               }
               if(!_loc12_)
               {
                  §§goto(addr130);
                  §§push(param1.gender);
               }
            }
            §§push("male");
            if(_loc11_ || Boolean(_loc3_))
            {
            }
            §§goto(addr130);
         }
         return _loc2_;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
            if(!(_loc2_ && Boolean(this)))
            {
               this._playfieldObjProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr82);
            }
            §§goto(addr74);
         }
         this._goodStockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
         if(!(_loc2_ && Boolean(this)))
         {
            addr74:
            this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
            §§goto(addr82);
         }
         addr82:
      }
      
      public function getSchoolBookVo(param1:BillboardObject) : SchoolBookVo
      {
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = true;
         var _loc3_:ProfessionalDTO = null;
         var _loc4_:Vector.<EducationAttributeVo> = null;
         var _loc5_:ProfessionalAttributeDTO = null;
         var _loc6_:Number = NaN;
         var _loc7_:TimerProxy = null;
         var _loc8_:TimerBarComponentVo = null;
         var _loc9_:EducationPhaseDTO = null;
         var _loc10_:* = NaN;
         var _loc11_:ConfigEducationStepDTO = null;
         var _loc12_:ConfigEducationStepDTO = null;
         var _loc13_:PlayfieldObjectsProxy = null;
         var _loc14_:String = null;
         var _loc15_:InfrastructureBuildingFieldObject = null;
         var _loc2_:SchoolBookVo = new SchoolBookVo();
         if(!_loc18_)
         {
            if(param1 is AcademyFieldObject)
            {
               if(!_loc18_)
               {
                  this._academyFieldObject = param1 as AcademyFieldObject;
               }
            }
            §§goto(addr640);
         }
         _loc3_ = this._academyFieldObject.billboardObjectVo.buildingDTO.professionals[0];
         if(_loc19_ || Boolean(_loc3_))
         {
            _loc2_.student = this.getProfessionalSlotVo(_loc3_);
            if(_loc19_)
            {
               _loc2_.assignedProfessional = _loc3_;
               if(_loc18_)
               {
               }
            }
            addr100:
            _loc4_ = new Vector.<EducationAttributeVo>(0);
            for each(_loc5_ in _loc3_.attributes)
            {
               if(_loc19_ || Boolean(param1))
               {
                  _loc4_.push(new EducationAttributeVo(_loc5_));
               }
            }
            if(!(_loc18_ && Boolean(_loc2_)))
            {
               _loc2_.attributes = _loc4_;
               if(!(_loc18_ && Boolean(_loc3_)))
               {
                  _loc6_ = Number(this._configProxy.config.balanceParameters[ServerBalanceParameterConstants.EDUCATION_EXTENSION_TIME].value);
               }
            }
            _loc7_ = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
            _loc8_ = new TimerBarComponentVo();
            _loc9_ = this._academyFieldObject.academyFieldObjectVo.educationPhase;
            if(!(_loc18_ && Boolean(param1)))
            {
               _loc8_.currentTime = _loc7_.currentTimeStamp;
               if(_loc19_)
               {
               }
               addr333:
               _loc8_.targetTime = _loc9_.behaviourEndTime;
               if(!(_loc18_ && Boolean(param1)))
               {
                  _loc2_.progressInfo = _loc8_;
               }
               addr347:
               for each(_loc12_ in this._academyFieldObject.billboardObjectVo.buildingDTO.config.educationSteps)
               {
                  if(_loc12_.step == this._academyFieldObject.academyFieldObjectVo.educationPhase.educationStep)
                  {
                     _loc11_ = _loc12_;
                     break;
                  }
               }
               if(!(_loc18_ && Boolean(param1)))
               {
                  if(_loc11_)
                  {
                     if(_loc19_)
                     {
                        _loc2_.skillPointsToAdd = _loc11_.minSkillPointAdded;
                        if(_loc19_)
                        {
                           §§push(_loc2_);
                           §§push(LocaUtils);
                           §§push(_loc6_);
                           if(_loc19_ || Boolean(param1))
                           {
                              §§push(§§pop() / 1000);
                           }
                           §§pop().duration = §§pop().getDuration(§§pop());
                           if(!(_loc18_ && Boolean(this)))
                           {
                              _loc2_.pointCost = Math.abs(_loc11_.resourceCost);
                              if(_loc19_ || Boolean(this))
                              {
                                 _loc2_.dextroCost = Math.abs(_loc11_.goodCost);
                                 if(!_loc18_)
                                 {
                                    _loc2_.dextroAvailable = _loc2_.dextroCost <= this._goodStockProxy.dextroStock;
                                    if(!_loc18_)
                                    {
                                       _loc2_.educationPointsAvailable = _loc2_.pointCost <= this._resourceProxy.educationPoints;
                                       if(_loc18_)
                                       {
                                       }
                                       §§goto(addr640);
                                    }
                                    addr465:
                                    _loc2_.duration = LocaUtils.getDuration(0);
                                    if(_loc19_ || Boolean(_loc2_))
                                    {
                                    }
                                    addr487:
                                    _loc2_.dextroAvailable = true;
                                    if(_loc19_)
                                    {
                                       addr492:
                                       _loc2_.educationPointsAvailable = true;
                                       if(_loc18_ && Boolean(_loc3_))
                                       {
                                       }
                                    }
                                    §§goto(addr640);
                                 }
                                 §§goto(addr545);
                              }
                              addr482:
                              _loc2_.dextroCost = 0;
                              if(!_loc18_)
                              {
                                 §§goto(addr487);
                              }
                           }
                           §§goto(addr535);
                        }
                     }
                  }
                  else
                  {
                     _loc2_.skillPointsToAdd = 0;
                     if(_loc19_)
                     {
                        §§goto(addr465);
                     }
                  }
                  _loc2_.pointCost = 0;
                  if(_loc19_)
                  {
                     §§goto(addr482);
                  }
                  §§goto(addr492);
               }
               §§push(_loc9_.behaviourEndTime);
               if(_loc19_ || Boolean(param1))
               {
                  §§push(§§pop() <= _loc7_.currentTimeStamp);
                  if(!_loc18_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc18_ && Boolean(_loc2_)))
                        {
                           §§pop();
                           if(_loc19_)
                           {
                              §§push(_loc9_.behaviourEndTime);
                           }
                           §§goto(addr545);
                        }
                     }
                  }
                  addr532:
                  if(§§pop())
                  {
                     if(!_loc18_)
                     {
                        addr535:
                        _loc2_.educationIsFinished = true;
                        if(!(_loc18_ && Boolean(param1)))
                        {
                           addr545:
                           _loc13_ = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                           if(_loc19_)
                           {
                              _loc2_.departmentData = new SchoolBookDepartmentVo();
                              if(_loc19_)
                              {
                                 §§push(_loc2_.departmentData);
                                 if(_loc19_)
                                 {
                                    §§pop().infrastructureBuildings = _loc13_.infrastructureBuildingList;
                                    if(_loc19_)
                                    {
                                    }
                                 }
                                 addr572:
                                 §§pop().departmentThresholdBarVo = this.getDepartmentThresholdBarVo(_loc13_.infrastructureBuildingList);
                                 if(!(_loc18_ && Boolean(this)))
                                 {
                                    var _loc16_:int = 0;
                                    if(!(_loc18_ && Boolean(param1)))
                                    {
                                       for each(_loc15_ in _loc2_.departmentData.infrastructureBuildings)
                                       {
                                          _loc14_ = _loc15_.emergencyFieldObjectVo.department[0];
                                          if(!_loc18_)
                                          {
                                             _loc2_.departmentData.departmentGfxIds.push(EmergencyLayerProxy.getGfxIdByDepartment(_loc14_));
                                          }
                                       }
                                    }
                                 }
                              }
                              §§goto(addr572);
                              §§push(_loc2_.departmentData);
                           }
                           _loc2_.emergencyFeatureDisabled = this._playfieldObjProxy.infrastructureBuildingList.length == 0;
                        }
                        §§goto(addr640);
                     }
                     addr640:
                     return _loc2_;
                  }
                  §§goto(addr545);
               }
               §§goto(addr532);
               §§push(§§pop() > 0);
            }
            §§push(_loc8_);
            if(_loc19_)
            {
               §§push(_loc9_.behaviourEndTime);
               if(!(_loc18_ && Boolean(_loc2_)))
               {
                  §§push(0);
                  if(!(_loc18_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc19_)
                     {
                        §§push(§§pop());
                        if(!_loc18_)
                        {
                           if(!§§pop())
                           {
                              addr255:
                              if(_loc19_ || Boolean(_loc3_))
                              {
                                 §§pop();
                                 if(_loc19_ || Boolean(param1))
                                 {
                                 }
                                 addr250:
                                 §§push(_loc9_.behaviourEndTime);
                              }
                              §§pop().waitingForStart = §§pop();
                              if(_loc19_)
                              {
                                 §§push(this._academyFieldObject.billboardObjectVo.buildingDTO.config.educationBasicTime);
                                 if(!_loc18_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc18_)
                                    {
                                       _loc10_ = §§pop();
                                       addr293:
                                       if(_loc19_ || Boolean(param1))
                                       {
                                          §§push(_loc6_);
                                          if(_loc19_ || Boolean(param1))
                                          {
                                             §§push(§§pop() * _loc9_.educationStep);
                                          }
                                       }
                                       _loc10_ = §§pop();
                                       if(_loc19_ || Boolean(_loc2_))
                                       {
                                          _loc8_.cycleLength = _loc10_;
                                          if(_loc19_)
                                          {
                                          }
                                          §§goto(addr333);
                                       }
                                       §§goto(addr347);
                                    }
                                    §§push(§§pop() + §§pop());
                                    if(_loc19_)
                                    {
                                    }
                                 }
                                 §§goto(addr293);
                                 §§push(§§pop());
                              }
                              §§push(_loc8_);
                              §§push(_loc9_.behaviourEndTime);
                              if(!(_loc18_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop() - _loc10_);
                              }
                              §§pop().startTime = §§pop();
                              if(_loc18_ && Boolean(param1))
                              {
                              }
                              §§goto(addr333);
                           }
                           addr245:
                           §§push(§§pop());
                        }
                        if(!§§pop())
                        {
                           if(_loc18_)
                           {
                           }
                        }
                        §§goto(addr255);
                     }
                     §§pop();
                     §§goto(addr250);
                  }
                  addr242:
                  §§push(§§pop() == §§pop());
                  if(!_loc18_)
                  {
                     §§goto(addr245);
                  }
                  §§goto(addr255);
               }
               addr252:
               §§goto(addr255);
               §§push(§§pop() <= _loc7_.currentTimeStamp);
            }
            §§push(_loc9_.behaviourEndTime);
            if(_loc19_)
            {
               §§goto(addr242);
               §§push(-1);
            }
            §§goto(addr252);
         }
         _loc2_.skillPointsLeft = _loc3_.unspentSkillPoints;
         §§goto(addr100);
      }
      
      private function getDepartmentThresholdBarVo(param1:Vector.<InfrastructureBuildingFieldObject>) : Vector.<DepartmentThresholdBarVo>
      {
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = true;
         var _loc5_:InfrastructureBuildingFieldObject = null;
         var _loc6_:DepartmentThresholdBarVo = null;
         var _loc7_:DepartmentDetailViewVo = null;
         var _loc8_:Vector.<ConfigProfessionalAttributeThresholdDTO> = null;
         var _loc9_:* = NaN;
         var _loc10_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc11_:* = NaN;
         var _loc12_:ProfessionalDTO = null;
         var _loc2_:Vector.<DepartmentThresholdBarVo> = new Vector.<DepartmentThresholdBarVo>(0);
         var _loc3_:MainLayerProxy = facade.retrieveProxy(MainLayerProxy.NAME) as MainLayerProxy;
         var _loc4_:ProfessionalProxy = facade.retrieveProxy(ProfessionalProxy.NAME) as ProfessionalProxy;
         loop0:
         for each(_loc5_ in param1)
         {
            _loc6_ = new DepartmentThresholdBarVo();
            _loc7_ = _loc3_.getDepartmentDetailViewVo(_loc5_.emergencyFieldObjectVo.department[0]);
            _loc8_ = this.getThresholdDTOsBySecurityReference(_loc7_);
            if(_loc8_ == null)
            {
               if(!(_loc18_ || Boolean(_loc3_)))
               {
                  continue;
               }
               _loc2_.push(_loc6_);
               if(_loc18_)
               {
               }
               addr124:
               §§push(0);
               if(!_loc17_)
               {
                  var _loc15_:* = §§pop();
                  if(_loc18_ || Boolean(this))
                  {
                     var _loc16_:* = _loc8_;
                     while(true)
                     {
                        §§push(§§hasnext(_loc16_,_loc15_));
                        if(!(_loc17_ && Boolean(_loc2_)))
                        {
                           if(§§pop())
                           {
                              _loc10_ = §§nextvalue(_loc15_,_loc16_);
                              if(_loc10_)
                              {
                                 if(!(_loc17_ && Boolean(_loc3_)))
                                 {
                                    _loc6_.thresholds.push(_loc10_.copy);
                                    if(!_loc17_)
                                    {
                                       §§push(_loc9_);
                                       if(_loc18_ || Boolean(_loc2_))
                                       {
                                          if(§§pop() > _loc10_.threshold)
                                          {
                                             continue;
                                          }
                                          if(_loc17_)
                                          {
                                             continue;
                                          }
                                          §§push(_loc10_.threshold);
                                       }
                                       _loc9_ = §§pop();
                                    }
                                 }
                              }
                              continue;
                           }
                           if(_loc18_)
                           {
                              if(_loc17_ && Boolean(_loc3_))
                              {
                              }
                              addr274:
                              if(_loc18_ || Boolean(_loc3_))
                              {
                                 addr282:
                                 _loc6_.currentValue = _loc11_;
                                 if(_loc17_)
                                 {
                                 }
                                 addr319:
                                 _loc2_.push(_loc6_);
                                 continue loop0;
                              }
                              _loc6_.maxRange = _loc9_;
                              if(!(_loc17_ && Boolean(_loc3_)))
                              {
                                 addr304:
                                 _loc6_.showBubbles = true;
                                 if(!_loc18_)
                                 {
                                    continue loop0;
                                 }
                                 _loc6_.showPreview = true;
                                 if(_loc17_ && Boolean(param1))
                                 {
                                    continue loop0;
                                 }
                              }
                              §§goto(addr319);
                           }
                           §§goto(addr274);
                        }
                        break;
                     }
                     loop2:
                     while(§§pop())
                     {
                        _loc12_ = §§nextvalue(_loc15_,_loc16_);
                        if(!(_loc17_ && Boolean(_loc3_)))
                        {
                           §§push(_loc11_);
                           if(_loc18_ || Boolean(this))
                           {
                              §§push(§§pop() + _loc4_.getAttributePointsByType(_loc12_,ServerProfessionalConstants.ATTRIBUTE_PERCEPTION));
                              if(_loc18_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop());
                              }
                           }
                           _loc11_ = §§pop();
                        }
                        while(true)
                        {
                           continue loop2;
                        }
                     }
                     §§goto(addr273);
                  }
                  if(!(_loc17_ && Boolean(_loc2_)))
                  {
                     §§push(0);
                     if(_loc18_ || Boolean(_loc2_))
                     {
                     }
                     addr225:
                     _loc15_ = §§pop();
                     if(_loc18_)
                     {
                        _loc16_ = _loc5_.billboardObjectVo.buildingDTO.professionals;
                        §§goto(addr271);
                     }
                     §§goto(addr274);
                  }
                  §§goto(addr282);
               }
               _loc11_ = §§pop();
               if(_loc18_)
               {
                  §§goto(addr225);
                  §§push(0);
               }
               §§goto(addr304);
            }
            §§push(0);
            if(!(_loc17_ && Boolean(param1)))
            {
               §§push(§§pop());
               if(_loc18_ || Boolean(_loc2_))
               {
                  _loc9_ = §§pop();
                  if(_loc18_)
                  {
                     §§goto(addr124);
                  }
                  §§goto(addr282);
               }
               §§goto(addr124);
            }
            §§goto(addr225);
         }
         return _loc2_;
      }
      
      private function getThresholdDTOsBySecurityReference(param1:DepartmentDetailViewVo) : Vector.<ConfigProfessionalAttributeThresholdDTO>
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc2_:Vector.<ConfigProfessionalAttributeThresholdDTO> = param1.thresholds[ServerProfessionalConstants.ATTRIBUTE_PERCEPTION];
         var _loc3_:Vector.<ConfigProfessionalAttributeThresholdDTO> = new Vector.<ConfigProfessionalAttributeThresholdDTO>();
         for each(_loc4_ in _loc2_)
         {
            if(_loc8_)
            {
               if(param1.configSecurityGrades[0].id == _loc4_.optionalConfigId)
               {
                  if(_loc8_)
                  {
                     _loc3_.push(_loc4_);
                  }
               }
            }
         }
         return _loc3_;
      }
      
      private function getProfessionalSlotVo(param1:ProfessionalDTO) : ProfessionalSlotVo
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:Object = new Object();
         var _loc3_:* = "fire";
         if(_loc9_ || Boolean(this))
         {
            if(!param1.configSpecialisation)
            {
            }
            addr220:
            _loc2_.traits = buildTraits(param1);
            if(!(_loc10_ && Boolean(_loc2_)))
            {
               addr240:
               addr232:
               addr234:
               addr241:
               if(!param1.gender)
               {
                  §§push("female");
               }
               var _loc4_:String = §§pop();
               if(_loc9_ || Boolean(_loc2_))
               {
                  _loc2_.lib = "gui_professionals_" + _loc4_;
                  if(_loc9_)
                  {
                  }
                  addr262:
                  §§push(ResourceManager.getInstance());
                  §§push("rcl.professions.nameconvention");
                  if(_loc9_ || Boolean(param1))
                  {
                     addr281:
                     §§push("");
                     if(_loc9_)
                     {
                        §§push(§§pop() + §§pop());
                     }
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(!(_loc10_ && Boolean(param1)))
                     {
                        §§push(§§pop());
                     }
                     var _loc5_:* = §§pop();
                     §§push(ResourceManager.getInstance());
                     §§push("rcl.professions.firstnames.");
                     if(_loc9_ || Boolean(this))
                     {
                        §§push(§§pop() + _loc4_);
                     }
                     §§push("rcl.professions.firstnames.");
                     if(_loc9_)
                     {
                        §§push(§§pop() + _loc4_);
                        if(_loc9_)
                        {
                           §§push(§§pop() + ".");
                           if(_loc10_ && Boolean(_loc3_))
                           {
                           }
                        }
                        §§goto(addr322);
                     }
                     addr322:
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(!(_loc10_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                     }
                     var _loc6_:* = §§pop();
                     §§push(ResourceManager.getInstance());
                     §§push("rcl.professions.surnames.");
                     if(_loc9_)
                     {
                        §§push(§§pop() + _loc4_);
                     }
                     §§push("rcl.professions.surnames.");
                     if(!(_loc10_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop() + _loc4_);
                        if(_loc10_ && Boolean(this))
                        {
                        }
                        §§goto(addr368);
                     }
                     §§push(§§pop() + ".");
                     if(_loc9_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() + param1.surname);
                     }
                     addr368:
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(_loc9_ || Boolean(this))
                     {
                        §§push(§§pop());
                     }
                     var _loc7_:* = §§pop();
                     if(!_loc10_)
                     {
                        _loc2_.operationsLeft = param1.lifetime;
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           _loc2_.name = StringUtil.substitute(_loc5_,_loc6_,_loc7_);
                           if(_loc9_ || Boolean(this))
                           {
                           }
                        }
                        _loc2_.id = param1.id;
                     }
                     return new ProfessionalSlotVo(_loc2_,false);
                     §§push(§§pop() + param1.name);
                  }
                  §§push("rcl.professions.nameconvention.fistnamelastname");
                  if(_loc9_)
                  {
                     §§push(§§pop() + "");
                  }
                  §§goto(addr281);
               }
               _loc2_.img = "small_" + param1.gfxId;
               §§goto(addr262);
            }
            §§push("male");
            if(_loc9_)
            {
               addr238:
            }
            §§goto(addr240);
         }
         §§push(param1.configSpecialisation.department);
         if(!_loc10_)
         {
            var _loc8_:* = §§pop();
            if(_loc9_ || Boolean(this))
            {
               §§push(ServerTagConstants.FIRE_DEPARTMENT);
               if(_loc9_)
               {
                  §§push(_loc8_);
                  if(_loc9_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc9_ || Boolean(this))
                        {
                           §§push(0);
                           if(_loc10_)
                           {
                           }
                        }
                        addr164:
                        if(_loc9_ || Boolean(this))
                        {
                           switch(§§pop())
                           {
                              case 0:
                                 §§push("fire");
                                 if(_loc9_ || Boolean(_loc2_))
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc9_ || Boolean(_loc3_))
                                    {
                                    }
                                    addr175:
                                    _loc2_.profDep = param1.configSpecialisation.department;
                                    if(_loc9_ || Boolean(this))
                                    {
                                       _loc2_.profSpec = param1.configSpecialisation.rank;
                                       if(_loc9_ || Boolean(this))
                                       {
                                          _loc2_.profSpecGfx = param1.configSpecialisation.gfxId;
                                          if(_loc9_)
                                          {
                                          }
                                       }
                                       §§goto(addr220);
                                    }
                                    _loc2_.profSpecLoca = param1.configSpecialisation.locaId;
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr220);
                                 }
                                 else
                                 {
                                    addr70:
                                    _loc3_ = §§pop();
                                    if(!(_loc10_ && Boolean(this)))
                                    {
                                       §§goto(addr175);
                                    }
                                 }
                                 §§goto(addr232);
                              case 1:
                                 §§push("police");
                                 if(_loc9_ || Boolean(_loc3_))
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc9_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr175);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr70);
                                 }
                                 §§goto(addr240);
                              case 2:
                                 §§push("hospital");
                                 if(_loc9_)
                                 {
                                    §§goto(addr70);
                                 }
                                 §§goto(addr238);
                              default:
                                 §§goto(addr175);
                           }
                           §§goto(addr240);
                        }
                        §§goto(addr234);
                     }
                     else
                     {
                        §§push(ServerTagConstants.POLICE_DEPARTMENT);
                        if(_loc9_ || Boolean(param1))
                        {
                           §§push(_loc8_);
                           if(!(_loc10_ && Boolean(this)))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc9_ || Boolean(param1))
                                 {
                                    §§push(1);
                                    if(_loc10_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                                 §§goto(addr164);
                              }
                              else
                              {
                                 §§push(ServerTagConstants.HOSPITAL);
                              }
                           }
                        }
                     }
                  }
                  addr150:
                  if(§§pop() !== §§pop())
                  {
                     §§push(3);
                  }
                  §§goto(addr164);
               }
               §§goto(addr150);
               §§push(_loc8_);
            }
            §§push(2);
            if(_loc9_ || Boolean(this))
            {
            }
            §§goto(addr164);
         }
         §§goto(addr241);
      }
   }
}

