package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import flash.geom.Point;
   import mx.collections.ArrayList;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerAcademyVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerBoulderVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerCinemaVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerCitySquareVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerConfigPlayfieldItemVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerConstructionVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerDecorationVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerEmergencyVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerExpansionVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerHeaderVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerInfrastructureBuildingVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerInfrastructureDecorationVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerPowerPlantVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerProductionVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerResidentialVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerScheduledDropVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerSecurityGradeVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerShopVo;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerTownHallVo;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.SeparatorList;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerEnergyMoodComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerProductionComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerResidentialComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfoLayerShopComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.InfoLayerConfigPlayfieldItemVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.List;
   import spark.components.SkinnableContainer;
   
   public class FieldInfoComponent extends SkinnableContainer
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _skinParts = {
            "productionComponent":false,
            "masteryComponent":false,
            "flavourText":false,
            "residentIcon":false,
            "departmentProfessionalsComponent":false,
            "infoAcademicLabel":false,
            "harvestProgress":false,
            "modifierValueComponent":false,
            "contentGroup":false,
            "outcomeList":false,
            "needsList":false,
            "securityStatus":false,
            "departmentList":false,
            "headerComponent":true,
            "splitter":false,
            "residentialComponent":false,
            "levelNumberLabel":false,
            "infoLabel":false,
            "shopComponent":false,
            "moodEnergyComponent":false,
            "buildCostsComponent":false,
            "improvementIcons":false,
            "expansionComponent":false
         };
      }
      
      private var _position:Point;
      
      private var _data:FieldInfoLayerHeaderVo;
      
      private var _dataIsDirty:Boolean;
      
      public var headerComponent:InfoLayerHeaderComponent;
      
      public var outcomeList:List;
      
      public var residentIcon:BriskImageDynaLib;
      
      public var harvestProgress:TimerBarComponent;
      
      public var improvementIcons:ImprovementIconComponent;
      
      public var masteryComponent:FieldInfoLayerMasteryComponent;
      
      public var securityStatus:SecurityStatusComponent;
      
      public var modifierValueComponent:ModifierValueComponent;
      
      public var needsList:SeparatorList;
      
      public var splitter:BriskImageDynaLib;
      
      public var expansionComponent:ExpansionComponent;
      
      public var infoLabel:LocaLabel;
      
      public var buildCostsComponent:BuildCostsComponent;
      
      public var flavourText:LocaLabel;
      
      public var infoAcademicLabel:LocaLabel;
      
      public var departmentList:List;
      
      public var departmentProfessionalsComponent:DepartmentProfessionalComponent;
      
      public var residentialComponent:InfoLayerResidentialComponent;
      
      public var productionComponent:InfoLayerProductionComponent;
      
      public var shopComponent:InfoLayerShopComponent;
      
      public var moodEnergyComponent:InfoLayerEnergyMoodComponent;
      
      public var levelNumberLabel:LocaLabel;
      
      public function FieldInfoComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      public function set position(param1:Point) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(param1,this._position))
            {
               if(_loc2_ || _loc2_)
               {
                  this._position = param1;
                  if(_loc2_)
                  {
                     invalidateDisplayList();
                  }
               }
            }
         }
      }
      
      public function set data(param1:FieldInfoLayerHeaderVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._data = param1;
                  if(_loc2_)
                  {
                  }
               }
               invalidateProperties();
               if(_loc3_)
               {
                  this._dataIsDirty = true;
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               §§push(this._dataIsDirty);
               if(!(_loc1_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        this._dataIsDirty = false;
                        if(_loc2_ || Boolean(this))
                        {
                           this.headerComponent.data = this._data;
                           if(_loc2_)
                           {
                              §§push(this._data);
                              if(_loc2_)
                              {
                                 §§push(§§pop() is FieldInfoLayerResidentialVo);
                                 if(_loc2_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc2_)
                                       {
                                          this.updateResidential(this._data as FieldInfoLayerResidentialVo);
                                          if(!(_loc2_ || _loc2_))
                                          {
                                             addr347:
                                             this.updateTownHall(this._data as FieldInfoLayerTownHallVo);
                                             if(!(_loc2_ || _loc2_))
                                             {
                                                addr565:
                                                this.updateConfigPlayfieldItem(this._data as FieldInfoLayerConfigPlayfieldItemVo);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          addr500:
                                       }
                                    }
                                    else
                                    {
                                       §§push(this._data);
                                       if(_loc2_ || _loc2_)
                                       {
                                          §§push(§§pop() is FieldInfoLayerProductionVo);
                                          if(_loc2_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc1_ && _loc2_))
                                                {
                                                   this.updateProduction(this._data as FieldInfoLayerProductionVo);
                                                   if(!(_loc2_ || _loc1_))
                                                   {
                                                      §§goto(addr565);
                                                   }
                                                }
                                                else
                                                {
                                                   addr287:
                                                   this.updateBoulder(this._data as FieldInfoLayerBoulderVo);
                                                   if(!_loc2_)
                                                   {
                                                      addr317:
                                                      this.updateConstruction(this._data as FieldInfoLayerConstructionVo);
                                                      if(_loc1_ && _loc1_)
                                                      {
                                                         addr397:
                                                         this.updateSecurityGrade(this._data as FieldInfoLayerSecurityGradeVo);
                                                         if(_loc1_ && _loc1_)
                                                         {
                                                            addr517:
                                                            this.updateCinema(this._data as FieldInfoLayerCinemaVo);
                                                            if(_loc2_)
                                                            {
                                                               addr525:
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr410:
                                                         }
                                                      }
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(this._data);
                                                if(!_loc1_)
                                                {
                                                   §§push(§§pop() is FieldInfoLayerShopVo);
                                                   if(_loc2_ || Boolean(this))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!(_loc1_ && _loc1_))
                                                         {
                                                            this.updateShop(this._data as FieldInfoLayerShopVo);
                                                            if(_loc2_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(this._data);
                                                         if(_loc2_ || _loc1_)
                                                         {
                                                         }
                                                         addr510:
                                                         §§push(§§pop() is FieldInfoLayerCinemaVo);
                                                         if(!_loc1_)
                                                         {
                                                            addr514:
                                                            if(§§pop())
                                                            {
                                                               if(_loc2_)
                                                               {
                                                                  §§goto(addr517);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(this._data);
                                                               if(!_loc1_)
                                                               {
                                                                  addr530:
                                                                  §§push(§§pop() is FieldInfoLayerScheduledDropVo);
                                                                  if(_loc2_)
                                                                  {
                                                                     addr534:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc2_)
                                                                        {
                                                                           this.updateScheduledDrop(this._data as FieldInfoLayerScheduledDropVo);
                                                                           addr537:
                                                                           if(_loc2_ || Boolean(this))
                                                                           {
                                                                           }
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(this._data);
                                                                     }
                                                                  }
                                                               }
                                                               addr560:
                                                               §§push(§§pop() is FieldInfoLayerConfigPlayfieldItemVo);
                                                            }
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(!_loc1_)
                                                            {
                                                               §§goto(addr565);
                                                            }
                                                         }
                                                      }
                                                   }
                                                   addr339:
                                                   if(§§pop())
                                                   {
                                                      if(_loc2_ || _loc2_)
                                                      {
                                                         §§goto(addr347);
                                                      }
                                                      §§goto(addr565);
                                                   }
                                                   else
                                                   {
                                                      §§push(this._data);
                                                      if(!_loc1_)
                                                      {
                                                         §§push(§§pop() is FieldInfoLayerEmergencyVo);
                                                         if(_loc2_)
                                                         {
                                                            addr369:
                                                            if(§§pop())
                                                            {
                                                               if(!_loc2_)
                                                               {
                                                                  §§goto(addr525);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(this._data);
                                                               if(!_loc1_)
                                                               {
                                                                  §§push(§§pop() is FieldInfoLayerSecurityGradeVo);
                                                                  if(_loc2_)
                                                                  {
                                                                  }
                                                                  addr484:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc2_ || Boolean(this))
                                                                     {
                                                                        addr492:
                                                                        this.updateAcademy(this._data as FieldInfoLayerAcademyVo);
                                                                        if(!_loc1_)
                                                                        {
                                                                           §§goto(addr500);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr517);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(this._data);
                                                                     if(_loc2_ || _loc1_)
                                                                     {
                                                                        §§goto(addr510);
                                                                     }
                                                                     §§goto(addr530);
                                                                  }
                                                               }
                                                               addr475:
                                                               §§push(§§pop() is FieldInfoLayerAcademyVo);
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  §§goto(addr484);
                                                               }
                                                               §§goto(addr514);
                                                            }
                                                         }
                                                         §§goto(addr510);
                                                      }
                                                      addr420:
                                                      §§push(§§pop() is FieldInfoLayerInfrastructureDecorationVo);
                                                      if(!_loc1_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                               this.updateInfrastructureDecoration(this._data as FieldInfoLayerInfrastructureDecorationVo);
                                                               if(!_loc2_)
                                                               {
                                                                  §§goto(addr525);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr500);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(this._data);
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                               addr450:
                                                               §§push(§§pop() is FieldInfoLayerInfrastructureBuildingVo);
                                                               if(_loc2_)
                                                               {
                                                                  addr454:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc2_ || _loc2_)
                                                                     {
                                                                        addr462:
                                                                        this.updateInfrastructureBuilding(this._data as FieldInfoLayerInfrastructureBuildingVo);
                                                                        if(_loc1_)
                                                                        {
                                                                           §§goto(addr492);
                                                                        }
                                                                        else
                                                                        {
                                                                           addr470:
                                                                        }
                                                                     }
                                                                     §§goto(addr500);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(this._data);
                                                                     if(!_loc1_)
                                                                     {
                                                                        §§goto(addr475);
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr534);
                                                            }
                                                            §§goto(addr530);
                                                         }
                                                      }
                                                      §§goto(addr484);
                                                   }
                                                }
                                                addr243:
                                                §§push(§§pop() is FieldInfoLayerCitySquareVo);
                                                if(_loc2_ || _loc1_)
                                                {
                                                }
                                                §§goto(addr369);
                                             }
                                          }
                                          addr197:
                                          if(§§pop())
                                          {
                                             if(!_loc2_)
                                             {
                                                addr385:
                                             }
                                          }
                                          else
                                          {
                                             §§push(this._data);
                                             if(_loc2_)
                                             {
                                             }
                                             §§goto(addr420);
                                          }
                                       }
                                       §§push(§§pop() is FieldInfoLayerDecorationVo);
                                       if(_loc2_ || _loc1_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc2_)
                                             {
                                             }
                                             addr178:
                                          }
                                          else
                                          {
                                             §§push(this._data);
                                             if(_loc2_ || _loc1_)
                                             {
                                                §§push(§§pop() is FieldInfoLayerPowerPlantVo);
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   §§goto(addr197);
                                                }
                                                §§goto(addr454);
                                             }
                                             §§goto(addr450);
                                          }
                                       }
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(!(_loc1_ && _loc1_))
                                    {
                                       this.updateCitySquare(this._data as FieldInfoLayerCitySquareVo);
                                       if(_loc1_)
                                       {
                                          §§goto(addr470);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(this._data);
                                    if(!_loc1_)
                                    {
                                       addr273:
                                       §§push(§§pop() is FieldInfoLayerBoulderVo);
                                       if(_loc2_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc2_)
                                             {
                                                §§goto(addr287);
                                             }
                                             else
                                             {
                                                §§goto(addr470);
                                             }
                                          }
                                          else
                                          {
                                             §§push(this._data);
                                             if(!(_loc1_ && Boolean(this)))
                                             {
                                                §§push(§§pop() is FieldInfoLayerConstructionVo);
                                                if(!_loc1_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc1_ && Boolean(this)))
                                                      {
                                                         §§goto(addr317);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr385);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(this._data);
                                                      if(!_loc1_)
                                                      {
                                                         §§push(§§pop() is FieldInfoLayerTownHallVo);
                                                         if(_loc2_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr475);
                                                   }
                                                }
                                                §§goto(addr339);
                                             }
                                             §§goto(addr420);
                                          }
                                       }
                                    }
                                    §§goto(addr560);
                                 }
                              }
                              §§push(§§pop() is FieldInfoLayerExpansionVo);
                              if(_loc2_)
                              {
                                 if(§§pop())
                                 {
                                    if(!(_loc1_ && Boolean(this)))
                                    {
                                       this.updateExpansion(this._data as FieldInfoLayerExpansionVo);
                                       if(_loc1_ && _loc2_)
                                       {
                                          §§goto(addr462);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr517);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this._data);
                                    if(_loc2_)
                                    {
                                       §§goto(addr243);
                                    }
                                    §§goto(addr273);
                                 }
                              }
                              §§goto(addr454);
                           }
                        }
                     }
                     this.updateDecoration(this._data as FieldInfoLayerDecorationVo);
                     if(!_loc1_)
                     {
                        §§goto(addr178);
                     }
                     else
                     {
                        §§goto(addr410);
                     }
                  }
                  §§goto(addr571);
               }
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§goto(addr397);
                  }
                  else
                  {
                     §§goto(addr462);
                  }
               }
               else
               {
                  §§push(this._data);
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr420);
                  }
                  §§goto(addr510);
               }
               §§goto(addr571);
            }
            this.updatePowerPlant(this._data as FieldInfoLayerPowerPlantVo);
            if(_loc1_)
            {
               §§goto(addr410);
            }
            §§goto(addr571);
         }
         this.updateEmergency(this._data as FieldInfoLayerEmergencyVo);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr385);
         }
         else
         {
            §§goto(addr537);
         }
      }
      
      private function updateInfrastructureBuilding(param1:FieldInfoLayerInfrastructureBuildingVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(this.infoLabel);
            if(!(_loc4_ && Boolean(param1)))
            {
               if(§§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(this.infoLabel);
                     if(_loc3_)
                     {
                        §§pop().text = param1.infoText;
                        addr186:
                        if(!_loc4_)
                        {
                           §§push(this.infoLabel);
                        }
                        invalidateDisplayList();
                     }
                  }
                  addr170:
                  this.departmentProfessionalsComponent.visible = this.departmentProfessionalsComponent.includeInLayout = true;
                  addr168:
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr186);
                  }
               }
               addr59:
               §§push(this.splitter);
               if(!(_loc4_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        addr76:
                        §§push(this.splitter);
                     }
                     §§goto(addr168);
                  }
                  addr96:
                  §§push(this.modifierValueComponent);
                  if(_loc3_ || Boolean(param1))
                  {
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(this.modifierValueComponent);
                           if(_loc3_)
                           {
                           }
                           addr124:
                           var _loc2_:Boolean;
                           this.modifierValueComponent.visible = _loc2_ = true;
                           §§pop().includeInLayout = _loc2_;
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr186);
                     }
                     §§push(this.departmentProfessionalsComponent);
                     if(_loc3_ || _loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§push(this.departmentProfessionalsComponent);
                              if(_loc4_ && _loc2_)
                              {
                              }
                           }
                           §§goto(addr170);
                        }
                        §§goto(addr186);
                     }
                     §§pop().data = param1.departmentProfessionalData;
                     if(!_loc4_)
                     {
                        §§goto(addr170);
                     }
                     §§goto(addr186);
                  }
                  §§pop().data = param1.modifierValueVo;
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr124);
                     §§push(this.modifierValueComponent);
                  }
                  §§goto(addr170);
               }
               this.splitter.visible = _loc2_ = true;
               §§pop().includeInLayout = _loc2_;
               if(_loc3_)
               {
                  §§goto(addr96);
               }
            }
            this.infoLabel.visible = _loc2_ = true;
            §§pop().includeInLayout = _loc2_;
            if(!(_loc4_ && _loc2_))
            {
               §§goto(addr59);
            }
            §§goto(addr76);
         }
      }
      
      private function updateCinema(param1:FieldInfoLayerCinemaVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(this.infoLabel);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this.infoLabel);
                  }
               }
            }
            §§pop().text = param1.infoText;
            if(_loc2_ || _loc2_)
            {
            }
            addr72:
            invalidateDisplayList();
            §§goto(addr74);
         }
         §§push(this.modifierValueComponent);
         if(_loc2_)
         {
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§push(this.modifierValueComponent);
               }
               addr74:
               return;
            }
            §§goto(addr72);
         }
         §§pop().data = param1.moodEnergyModifierValueVo;
         if(_loc3_ && Boolean(this))
         {
         }
         §§goto(addr72);
      }
      
      private function updateScheduledDrop(param1:FieldInfoLayerScheduledDropVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            §§push(this.infoLabel);
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(param1.flavourText);
                     if(_loc3_)
                     {
                        §§push(§§pop() == null);
                        if(!_loc4_)
                        {
                           §§push(!§§pop());
                           if(!_loc4_)
                           {
                              §§push(§§pop());
                              if(!_loc4_)
                              {
                                 addr85:
                                 if(§§pop())
                                 {
                                    if(!(_loc4_ && Boolean(param1)))
                                    {
                                       §§pop();
                                       addr109:
                                       if(_loc3_ || Boolean(this))
                                       {
                                          §§push(param1.flavourText);
                                          if(_loc3_)
                                          {
                                          }
                                          addr111:
                                          addr112:
                                          §§push(§§pop() == " ");
                                          if(_loc3_ || _loc2_)
                                          {
                                             §§push(!§§pop());
                                             if(_loc4_)
                                             {
                                             }
                                          }
                                          §§pop();
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             addr392:
                                             addr391:
                                             addr390:
                                             addr388:
                                             if(Boolean(param1.harvestProgress.cycleLength))
                                             {
                                                if(!(_loc4_ && _loc3_))
                                                {
                                                   addr400:
                                                   §§push(this.harvestProgress);
                                                   if(_loc3_)
                                                   {
                                                      addr409:
                                                      var _loc2_:*;
                                                      this.harvestProgress.visible = _loc2_ = true;
                                                      addr411:
                                                      addr410:
                                                      §§push(_loc2_);
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         §§pop().includeInLayout = §§pop();
                                                         if(_loc4_ && _loc3_)
                                                         {
                                                         }
                                                         addr527:
                                                         invalidateDisplayList();
                                                         §§goto(addr529);
                                                      }
                                                      addr430:
                                                      §§pop().activeTimer = §§pop();
                                                      if(_loc3_)
                                                      {
                                                         §§push(this.splitter);
                                                         if(!(_loc4_ && _loc3_))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc3_)
                                                               {
                                                                  addr445:
                                                                  §§push(this.splitter);
                                                                  if(!_loc4_)
                                                                  {
                                                                     §§push(this.splitter);
                                                                     if(_loc3_)
                                                                     {
                                                                        §§push(true);
                                                                        if(_loc3_ || _loc2_)
                                                                        {
                                                                           addr516:
                                                                           §§push(§§pop());
                                                                           if(_loc3_)
                                                                           {
                                                                              _loc2_ = §§pop();
                                                                              if(!_loc4_)
                                                                              {
                                                                                 §§pop().visible = §§pop();
                                                                                 if(_loc3_ || Boolean(param1))
                                                                                 {
                                                                                    §§push(_loc2_);
                                                                                    if(_loc3_ || Boolean(this))
                                                                                    {
                                                                                       if(_loc3_)
                                                                                       {
                                                                                          §§pop().includeInLayout = §§pop();
                                                                                          if(_loc3_ || _loc3_)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    addr519:
                                                                                    §§pop().includeInLayout = §§pop();
                                                                                    if(_loc3_ || Boolean(param1))
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 addr518:
                                                                                 §§goto(addr519);
                                                                              }
                                                                              addr517:
                                                                              §§goto(addr518);
                                                                              §§push(_loc2_);
                                                                           }
                                                                           §§pop().visible = §§pop();
                                                                           §§goto(addr517);
                                                                        }
                                                                        addr515:
                                                                        _loc2_ = §§pop();
                                                                        §§goto(addr516);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr513:
                                                                        §§push(false);
                                                                     }
                                                                     §§goto(addr515);
                                                                     §§push(§§pop());
                                                                  }
                                                                  else
                                                                  {
                                                                     addr506:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc4_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               addr529:
                                                               return;
                                                            }
                                                            addr494:
                                                         }
                                                      }
                                                      §§goto(addr527);
                                                      addr408:
                                                      addr407:
                                                      addr406:
                                                      addr404:
                                                   }
                                                   §§goto(addr430);
                                                   §§push(true);
                                                }
                                             }
                                             else
                                             {
                                                §§push(this.splitter);
                                                if(!_loc4_)
                                                {
                                                   §§goto(addr506);
                                                }
                                             }
                                             addr511:
                                             §§goto(addr513);
                                             §§push(this.splitter);
                                          }
                                          §§goto(addr511);
                                          §§push(this.splitter);
                                       }
                                       §§goto(addr111);
                                       §§push(param1.flavourText);
                                    }
                                 }
                                 §§push(§§pop());
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                                 addr377:
                                 if(§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       §§goto(addr111);
                                    }
                                 }
                                 §§goto(addr392);
                              }
                              if(§§pop())
                              {
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§pop();
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§goto(addr109);
                                    }
                                 }
                              }
                           }
                           addr331:
                           §§push(§§pop());
                           if(_loc3_ || Boolean(this))
                           {
                              if(§§pop())
                              {
                                 if(!_loc4_)
                                 {
                                    addr342:
                                    §§pop();
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§push(param1.harvestProgress);
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          §§push(§§pop().targetTime);
                                          if(_loc3_ || _loc2_)
                                          {
                                             §§push(§§pop());
                                             if(_loc4_ && _loc3_)
                                             {
                                             }
                                             §§goto(addr111);
                                          }
                                          §§goto(addr391);
                                       }
                                       §§goto(addr390);
                                    }
                                    §§goto(addr445);
                                 }
                                 §§goto(addr392);
                              }
                              §§push(§§pop());
                           }
                           §§goto(addr377);
                        }
                        if(§§pop())
                        {
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(this.infoLabel);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§pop().text = param1.flavourText;
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(this.infoLabel);
                                    if(_loc3_)
                                    {
                                    }
                                    addr221:
                                    §§pop().visible = _loc2_ = false;
                                    addr224:
                                    §§pop().includeInLayout = _loc2_;
                                    if(!(_loc4_ && _loc2_))
                                    {
                                       invalidateDisplayList();
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr400);
                                    }
                                    §§goto(addr494);
                                    addr218:
                                    addr220:
                                    addr219:
                                 }
                                 §§goto(addr388);
                              }
                           }
                           addr323:
                           §§push(param1.showHarvestProgress);
                           if(!_loc4_)
                           {
                              addr327:
                              §§push(§§pop());
                              if(!_loc4_)
                              {
                                 §§goto(addr331);
                              }
                           }
                           §§goto(addr342);
                        }
                        else
                        {
                           §§push(this.infoLabel);
                        }
                        §§goto(addr218);
                        §§push(this.infoLabel);
                     }
                     §§push("");
                     if(_loc3_ || _loc3_)
                     {
                        §§push(§§pop() == §§pop());
                        if(!_loc4_)
                        {
                           §§push(!§§pop());
                           if(!(_loc4_ && _loc2_))
                           {
                              §§goto(addr85);
                           }
                           §§goto(addr331);
                        }
                        §§goto(addr327);
                     }
                     §§goto(addr112);
                  }
               }
               addr236:
               §§push(this.harvestProgress);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(this.harvestProgress);
                        if(!(_loc4_ && _loc3_))
                        {
                           §§pop().data = param1.harvestProgress;
                           if(!_loc4_)
                           {
                              §§push(this.harvestProgress);
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(this.harvestProgress);
                                 if(!_loc4_)
                                 {
                                    §§push(false);
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(§§pop());
                                       if(!_loc4_)
                                       {
                                          _loc2_ = §§pop();
                                          if(!_loc4_)
                                          {
                                             §§pop().visible = §§pop();
                                             if(_loc3_)
                                             {
                                                §§push(_loc2_);
                                                if(!(_loc4_ && Boolean(param1)))
                                                {
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      §§pop().includeInLayout = §§pop();
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         §§goto(addr323);
                                                      }
                                                   }
                                                   §§goto(addr430);
                                                }
                                                §§goto(addr411);
                                             }
                                             §§goto(addr410);
                                          }
                                          §§goto(addr409);
                                       }
                                       §§goto(addr408);
                                    }
                                    §§goto(addr407);
                                 }
                                 §§goto(addr406);
                              }
                              §§goto(addr400);
                           }
                           §§goto(addr494);
                        }
                     }
                     §§goto(addr400);
                  }
                  §§goto(addr527);
               }
               §§goto(addr404);
            }
            §§push(this.infoLabel);
            if(_loc3_ || Boolean(param1))
            {
               §§push(true);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(!_loc4_)
                  {
                     _loc2_ = §§pop();
                     if(!(_loc4_ && _loc3_))
                     {
                        §§pop().visible = §§pop();
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(_loc2_);
                           if(!(_loc4_ && _loc2_))
                           {
                              if(!_loc4_)
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc3_)
                                 {
                                    invalidateDisplayList();
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§goto(addr236);
                                    }
                                 }
                              }
                              §§goto(addr494);
                           }
                        }
                     }
                     §§goto(addr224);
                  }
                  §§goto(addr221);
               }
               §§goto(addr220);
            }
            else
            {
               §§goto(addr221);
            }
         }
         §§goto(addr400);
         §§push(this.harvestProgress);
      }
      
      private function updateConfigPlayfieldItem(param1:FieldInfoLayerConfigPlayfieldItemVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.residentialComponent);
            if(_loc2_ || Boolean(param1))
            {
               if(§§pop())
               {
                  §§goto(addr159);
               }
               addr41:
               §§push(this.productionComponent);
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(§§pop())
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     §§goto(addr159);
                  }
                  addr79:
                  §§push(this.shopComponent);
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr105);
                  }
                  §§pop().data = new InfoLayerConfigPlayfieldItemVo(param1.config);
                  if(!_loc3_)
                  {
                     addr105:
                     if(§§pop())
                     {
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           addr96:
                           §§push(this.shopComponent);
                        }
                     }
                     §§push(this.moodEnergyComponent);
                     if(!_loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                              §§push(this.moodEnergyComponent);
                           }
                           §§goto(addr159);
                        }
                        §§goto(addr126);
                     }
                     §§pop().data = new InfoLayerConfigPlayfieldItemVo(param1.config);
                     if(_loc2_ || _loc3_)
                     {
                        addr126:
                        §§push(this.levelNumberLabel);
                        if(_loc2_ || _loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr159);
                              }
                           }
                        }
                     }
                     §§goto(addr159);
                  }
                  §§goto(addr126);
               }
               §§pop().data = new InfoLayerConfigPlayfieldItemVo(param1.config);
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr79);
               }
               §§goto(addr96);
            }
            §§pop().data = new InfoLayerConfigPlayfieldItemVo(param1.config);
            if(_loc2_)
            {
               §§goto(addr41);
            }
            addr159:
            if(!(_loc3_ && _loc3_))
            {
               §§push(this.residentialComponent);
            }
            this.levelNumberLabel.text = (param1.config.upgradeLevel + 1).toString();
            return;
         }
         §§goto(addr41);
         §§push(this.productionComponent);
      }
      
      private function updateAcademy(param1:FieldInfoLayerAcademyVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this.infoLabel);
            if(_loc4_)
            {
               addr70:
               if(§§pop())
               {
                  if(_loc4_ || _loc2_)
                  {
                     §§push(this.infoLabel);
                     if(_loc4_ || _loc3_)
                     {
                        §§pop().text = param1.infoText;
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§push(this.infoLabel);
                        }
                     }
                  }
               }
               §§push(this.modifierValueComponent);
               if(_loc4_)
               {
                  if(§§pop())
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        addr82:
                        §§push(this.modifierValueComponent);
                        if(_loc3_ && _loc2_)
                        {
                        }
                        addr103:
                        §§pop().includeInLayout = this.modifierValueComponent.visible = true;
                        if(_loc3_)
                        {
                        }
                     }
                     var _loc2_:* = param1.layerMode;
                     addr146:
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        §§push(FieldInfoLayerProxy.INFOLAYER_HARVEST_WAIT);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(_loc2_);
                           if(_loc4_ || Boolean(this))
                           {
                              §§goto(addr380);
                           }
                           §§goto(addr379);
                        }
                        addr379:
                        if(§§pop() === §§pop())
                        {
                           addr380:
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ && Boolean(this))
                              {
                              }
                              §§goto(addr388);
                           }
                           else
                           {
                              §§push(FieldInfoLayerProxy.INFOLAYER_HARVEST_READY);
                           }
                           §§push(1);
                           if(_loc4_)
                           {
                           }
                           §§goto(addr388);
                        }
                        else
                        {
                           §§push(2);
                        }
                        addr388:
                        switch(§§pop())
                        {
                           case 0:
                              §§push(this.harvestProgress);
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                       §§push(this.harvestProgress);
                                       if(!(_loc3_ && Boolean(_loc2_)))
                                       {
                                          §§push(false);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§pop().revertFlow = §§pop();
                                             addr299:
                                             if(_loc4_ || Boolean(_loc2_))
                                             {
                                                §§push(this.harvestProgress);
                                                if(_loc4_)
                                                {
                                                   §§push(true);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   addr324:
                                                   §§pop().includeInLayout = §§pop();
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   addr397:
                                                   invalidateDisplayList();
                                                   break;
                                                }
                                                addr318:
                                                §§push(this.harvestProgress);
                                                if(!(_loc3_ && Boolean(_loc2_)))
                                                {
                                                   §§push(true);
                                                   if(_loc4_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc4_ || Boolean(this))
                                                      {
                                                         _loc2_ = §§pop();
                                                         addr321:
                                                         if(_loc4_ || Boolean(this))
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(_loc4_)
                                                            {
                                                               §§push(_loc2_);
                                                               if(_loc4_)
                                                               {
                                                                  if(_loc4_ || Boolean(_loc2_))
                                                                  {
                                                                     §§pop().includeInLayout = §§pop();
                                                                     if(_loc4_ || Boolean(_loc2_))
                                                                     {
                                                                        §§push(this.harvestProgress);
                                                                        if(!_loc3_)
                                                                        {
                                                                           §§pop().data = param1.harvestProgressVo;
                                                                           if(_loc3_ && _loc3_)
                                                                           {
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr397);
                                                                  }
                                                                  §§goto(addr324);
                                                               }
                                                               addr323:
                                                               §§goto(addr324);
                                                            }
                                                            addr322:
                                                            §§goto(addr323);
                                                            §§push(_loc2_);
                                                         }
                                                         §§pop().visible = §§pop();
                                                         §§goto(addr322);
                                                      }
                                                      addr320:
                                                      _loc2_ = §§pop();
                                                      §§goto(addr321);
                                                   }
                                                   addr319:
                                                   §§goto(addr320);
                                                   §§push(§§pop());
                                                }
                                                §§goto(addr319);
                                                §§push(false);
                                             }
                                             §§push(this.harvestProgress);
                                             if(_loc3_)
                                             {
                                             }
                                             addr316:
                                             §§goto(addr318);
                                             §§push(this.harvestProgress);
                                          }
                                          §§pop().activeTimer = §§pop();
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                             §§push(this.harvestProgress);
                                             if(_loc4_ || Boolean(param1))
                                             {
                                                §§goto(addr318);
                                             }
                                             §§goto(addr316);
                                          }
                                       }
                                    }
                                    addr327:
                                 }
                                 §§goto(addr324);
                              }
                              §§push(false);
                              if(_loc4_ || _loc3_)
                              {
                                 §§pop().revertFlow = §§pop();
                                 if(_loc4_)
                                 {
                                    §§goto(addr316);
                                    §§push(this.harvestProgress);
                                 }
                                 break;
                              }
                              §§goto(addr324);
                           case 1:
                              §§push(this.harvestProgress);
                              if(!(_loc3_ && _loc3_))
                              {
                                 if(§§pop())
                                 {
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§goto(addr299);
                                    }
                                 }
                                 §§goto(addr327);
                              }
                              §§goto(addr299);
                           default:
                              §§goto(addr324);
                        }
                        return;
                        §§push(_loc2_);
                     }
                     §§push(0);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr388);
                     addr146:
                  }
                  §§push(this.infoAcademicLabel);
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr146);
                  }
                  addr137:
                  §§pop().includeInLayout = this.infoAcademicLabel.visible = true;
                  §§goto(addr146);
               }
               §§pop().data = param1.modifier;
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr103);
                  §§push(this.modifierValueComponent);
               }
            }
            this.infoLabel.visible = _loc2_ = true;
            §§pop().includeInLayout = _loc2_;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr70);
            }
            §§goto(addr82);
         }
         §§push(this.infoAcademicLabel);
         if(_loc4_)
         {
            §§pop().text = param1.traineeName;
            if(_loc4_)
            {
               §§push(this.infoAcademicLabel);
            }
            §§goto(addr146);
         }
         §§goto(addr137);
      }
      
      private function updateInfrastructureDecoration(param1:FieldInfoLayerInfrastructureDecorationVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(this.infoLabel);
            if(_loc3_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(this.infoLabel);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop().text = param1.infoText;
                        §§goto(addr177);
                     }
                  }
                  addr131:
                  §§push(this.modifierValueComponent);
                  if(!_loc4_)
                  {
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           addr138:
                           §§push(this.modifierValueComponent);
                           if(_loc3_)
                           {
                              §§pop().data = param1.modifierValueVo;
                              if(_loc3_ || _loc2_)
                              {
                              }
                           }
                        }
                        addr159:
                        §§push(this.modifierValueComponent);
                     }
                     §§goto(addr177);
                  }
                  §§pop().includeInLayout = this.modifierValueComponent.visible = true;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
                  §§goto(addr177);
               }
               addr64:
               §§push(this.splitter);
               if(_loc3_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc4_ && Boolean(param1))
                     {
                     }
                     §§goto(addr159);
                  }
                  addr101:
                  if(this.departmentList)
                  {
                     if(!_loc4_)
                     {
                        addr106:
                        this.departmentList.dataProvider = param1.departmentList;
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           var _loc2_:Boolean;
                           this.departmentList.visible = _loc2_ = true;
                           this.departmentList.includeInLayout = _loc2_;
                           if(_loc4_)
                           {
                           }
                           §§goto(addr138);
                        }
                     }
                     addr177:
                     if(!(_loc4_ && _loc2_))
                     {
                        §§push(this.infoLabel);
                     }
                     invalidateDisplayList();
                     return;
                  }
                  §§goto(addr131);
               }
               this.splitter.visible = _loc2_ = true;
               §§pop().includeInLayout = _loc2_;
               if(!_loc4_)
               {
                  §§goto(addr101);
               }
               §§goto(addr106);
            }
            this.infoLabel.visible = _loc2_ = true;
            §§pop().includeInLayout = _loc2_;
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr64);
            }
            §§goto(addr159);
         }
         §§goto(addr64);
         §§push(this.splitter);
      }
      
      private function updateSecurityGrade(param1:FieldInfoLayerSecurityGradeVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            §§push(this.infoLabel);
            if(_loc3_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(_loc4_)
                  {
                  }
                  addr91:
                  §§push(this.securityStatus);
                  if(!_loc4_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                           §§push(this.securityStatus);
                           if(_loc3_)
                           {
                           }
                           addr121:
                           §§pop().includeInLayout = this.securityStatus.visible = true;
                           if(_loc4_)
                           {
                           }
                           §§goto(addr134);
                        }
                     }
                     invalidateDisplayList();
                     addr134:
                     return;
                  }
                  §§pop().data = param1.securityGrades;
                  if(_loc3_ || _loc2_)
                  {
                     addr119:
                     §§goto(addr121);
                     §§push(this.securityStatus);
                  }
                  §§goto(addr121);
               }
               addr66:
               §§push(this.splitter);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(this.splitter);
                     }
                     §§goto(addr119);
                  }
                  §§goto(addr91);
               }
               var _loc2_:Boolean;
               this.splitter.visible = _loc2_ = true;
               §§pop().includeInLayout = _loc2_;
               if(_loc3_)
               {
                  §§goto(addr91);
               }
               §§goto(addr119);
            }
            addr41:
            §§pop().text = param1.infoText;
            if(!_loc4_)
            {
               addr48:
               this.infoLabel.visible = _loc2_ = true;
               this.infoLabel.includeInLayout = _loc2_;
               if(!_loc4_)
               {
                  §§goto(addr66);
               }
            }
            §§goto(addr121);
         }
         §§push(this.infoLabel);
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr41);
         }
         §§goto(addr48);
      }
      
      private function updateEmergency(param1:FieldInfoLayerEmergencyVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            addr56:
            §§push(this.infoLabel);
            if(_loc4_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
                  addr688:
                  §§push(this.securityStatus);
                  if(_loc4_ || _loc2_)
                  {
                     §§pop().data = param1.securityData;
                     §§goto(addr729);
                  }
                  addr716:
                  var _loc2_:*;
                  this.securityStatus.visible = _loc2_ = true;
                  §§pop().includeInLayout = _loc2_;
                  if(_loc4_ || _loc2_)
                  {
                     addr727:
                     invalidateDisplayList();
                  }
                  addr729:
                  if(_loc4_)
                  {
                     addr709:
                     §§push(this.securityStatus);
                  }
                  return;
                  addr715:
                  addr714:
                  addr713:
               }
               addr170:
               §§push(this.splitter);
               if(_loc4_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(this.splitter);
                        if(!_loc3_)
                        {
                           addr326:
                           §§push(this.splitter);
                           if(!_loc3_)
                           {
                              §§push(true);
                              if(!_loc3_)
                              {
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                    _loc2_ = §§pop();
                                    addr329:
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       §§pop().visible = §§pop();
                                       if(!_loc3_)
                                       {
                                          §§push(_loc2_);
                                          if(_loc4_)
                                          {
                                             if(_loc4_)
                                             {
                                                §§pop().includeInLayout = §§pop();
                                                if(_loc3_)
                                                {
                                                }
                                                addr480:
                                                this.harvestProgress.visible = _loc2_ = true;
                                                this.harvestProgress.includeInLayout = _loc2_;
                                                addr482:
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   addr491:
                                                   §§push(this.buildCostsComponent);
                                                   if(_loc4_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         addr681:
                                                         if(param1.emergencyStatus == EmergencyConstants.EMERGENCY_STATUS_STARTED)
                                                         {
                                                            if(!_loc3_)
                                                            {
                                                               §§goto(addr688);
                                                            }
                                                            §§goto(addr729);
                                                         }
                                                         §§goto(addr727);
                                                      }
                                                      addr620:
                                                      §§push(this.securityStatus);
                                                      if(_loc4_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc3_ && Boolean(param1)))
                                                            {
                                                               addr632:
                                                               §§push(this.securityStatus);
                                                               if(_loc4_)
                                                               {
                                                               }
                                                               §§goto(addr729);
                                                            }
                                                            §§goto(addr709);
                                                         }
                                                         §§goto(addr727);
                                                      }
                                                      §§push(this.securityStatus);
                                                      if(_loc4_ || _loc3_)
                                                      {
                                                         §§push(false);
                                                         if(!(_loc3_ && _loc3_))
                                                         {
                                                            §§push(§§pop());
                                                            if(!(_loc3_ && _loc3_))
                                                            {
                                                               _loc2_ = §§pop();
                                                               if(_loc4_)
                                                               {
                                                                  §§pop().visible = §§pop();
                                                                  if(_loc4_ || _loc3_)
                                                                  {
                                                                     §§push(_loc2_);
                                                                     if(!_loc3_)
                                                                     {
                                                                        if(_loc4_)
                                                                        {
                                                                           §§pop().includeInLayout = §§pop();
                                                                           if(_loc4_)
                                                                           {
                                                                              §§goto(addr681);
                                                                           }
                                                                           §§goto(addr727);
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr688);
                                                               }
                                                               §§goto(addr716);
                                                            }
                                                            §§goto(addr715);
                                                         }
                                                         §§goto(addr714);
                                                      }
                                                      §§goto(addr713);
                                                   }
                                                   addr507:
                                                   §§push(this.buildCostsComponent);
                                                   if(_loc4_)
                                                   {
                                                      §§push(false);
                                                      if(_loc4_)
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc4_)
                                                         {
                                                            _loc2_ = §§pop();
                                                            addr609:
                                                            if(!_loc3_)
                                                            {
                                                               §§pop().visible = §§pop();
                                                               if(_loc4_ || _loc2_)
                                                               {
                                                                  §§push(_loc2_);
                                                                  if(_loc4_ || _loc3_)
                                                                  {
                                                                     if(!(_loc3_ && Boolean(param1)))
                                                                     {
                                                                        §§pop().includeInLayout = §§pop();
                                                                        if(_loc4_)
                                                                        {
                                                                           §§push(param1.emergencyStatus);
                                                                           if(!(_loc3_ && _loc3_))
                                                                           {
                                                                              addr556:
                                                                              §§push(EmergencyConstants.EMERGENCY_STATUS_FAIL);
                                                                              if(!(_loc3_ && _loc2_))
                                                                              {
                                                                                 addr565:
                                                                                 §§push(§§pop() == §§pop());
                                                                                 if(!(_loc3_ && Boolean(param1)))
                                                                                 {
                                                                                    addr573:
                                                                                    addr574:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc3_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    addr585:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(!_loc3_)
                                                                                       {
                                                                                          addr604:
                                                                                          §§push(this.buildCostsComponent);
                                                                                          if(_loc4_ || Boolean(param1))
                                                                                          {
                                                                                             §§pop().data = param1.damageData;
                                                                                             if(!_loc3_)
                                                                                             {
                                                                                                addr602:
                                                                                                §§push(this.buildCostsComponent);
                                                                                             }
                                                                                          }
                                                                                          §§push(this.buildCostsComponent);
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr620);
                                                                                 }
                                                                                 addr577:
                                                                                 §§pop();
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    addr584:
                                                                                    §§goto(addr585);
                                                                                    §§push(param1.damageData.amountNeeded > 0);
                                                                                 }
                                                                                 §§goto(addr727);
                                                                              }
                                                                           }
                                                                           §§goto(addr681);
                                                                        }
                                                                        §§goto(addr709);
                                                                     }
                                                                     addr612:
                                                                     §§pop().includeInLayout = §§pop();
                                                                     if(!(_loc3_ && _loc2_))
                                                                     {
                                                                        §§goto(addr620);
                                                                     }
                                                                     §§goto(addr632);
                                                                  }
                                                                  addr611:
                                                                  §§goto(addr612);
                                                               }
                                                               addr610:
                                                               §§goto(addr611);
                                                               §§push(_loc2_);
                                                            }
                                                            §§pop().visible = §§pop();
                                                            §§goto(addr610);
                                                         }
                                                         addr608:
                                                         _loc2_ = §§pop();
                                                         §§goto(addr609);
                                                      }
                                                      addr607:
                                                      §§goto(addr608);
                                                      §§push(§§pop());
                                                   }
                                                   §§goto(addr607);
                                                   §§push(true);
                                                }
                                                §§push(this.buildCostsComponent);
                                                if(_loc4_ || Boolean(param1))
                                                {
                                                   §§goto(addr507);
                                                }
                                                §§goto(addr604);
                                             }
                                             addr332:
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc3_ && Boolean(this))
                                             {
                                             }
                                             §§goto(addr602);
                                          }
                                          addr331:
                                          §§goto(addr332);
                                       }
                                       addr330:
                                       §§goto(addr331);
                                       §§push(_loc2_);
                                    }
                                    §§pop().visible = §§pop();
                                    §§goto(addr330);
                                 }
                                 addr328:
                                 _loc2_ = §§pop();
                                 §§goto(addr329);
                              }
                              addr327:
                              §§goto(addr328);
                              §§push(§§pop());
                           }
                           §§goto(addr327);
                           §§push(false);
                        }
                     }
                     §§push(param1.emergencyStatus);
                     if(_loc4_)
                     {
                        §§push(EmergencyConstants.EMERGENCY_STATUS_SUCCESS);
                        if(_loc4_ || _loc2_)
                        {
                           §§push(§§pop() == §§pop());
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(§§pop());
                              if(_loc4_ || Boolean(this))
                              {
                                 addr240:
                                 if(!§§pop())
                                 {
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    §§goto(addr577);
                                 }
                                 addr319:
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                       addr322:
                                       §§push(this.splitter);
                                    }
                                    §§goto(addr727);
                                 }
                              }
                              addr285:
                              if(§§pop())
                              {
                                 if(_loc4_)
                                 {
                                    §§pop();
                                    if(_loc4_ || _loc3_)
                                    {
                                       §§push(param1.damageData);
                                       if(_loc4_ || Boolean(param1))
                                       {
                                          addr305:
                                          §§push(§§pop().amountNeeded);
                                          if(_loc4_)
                                          {
                                             §§push(0);
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§push(§§pop() == §§pop());
                                                if(_loc4_)
                                                {
                                                }
                                                §§goto(addr573);
                                             }
                                          }
                                       }
                                       §§goto(addr584);
                                    }
                                    addr352:
                                    §§push(this.harvestProgress);
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       addr368:
                                       §§push(true);
                                       if(!_loc3_)
                                       {
                                          §§pop().revertFlow = §§pop();
                                          if(_loc4_)
                                          {
                                             §§push(this.harvestProgress);
                                             if(!_loc3_)
                                             {
                                                §§push(this.harvestProgress);
                                                if(_loc4_)
                                                {
                                                   §§push(false);
                                                   if(_loc4_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc4_)
                                                      {
                                                         _loc2_ = §§pop();
                                                         if(_loc4_ || _loc3_)
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(_loc4_ || Boolean(param1))
                                                            {
                                                               §§push(_loc2_);
                                                               if(_loc4_ || _loc2_)
                                                               {
                                                                  if(_loc4_)
                                                                  {
                                                                     §§pop().includeInLayout = §§pop();
                                                                     if(_loc4_ || Boolean(this))
                                                                     {
                                                                        §§push(param1.emergencyStatus);
                                                                        if(_loc4_ || _loc3_)
                                                                        {
                                                                           addr432:
                                                                           §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
                                                                           if(!(_loc3_ && Boolean(param1)))
                                                                           {
                                                                              if(§§pop() == §§pop())
                                                                              {
                                                                                 if(_loc3_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              §§goto(addr491);
                                                                           }
                                                                        }
                                                                        §§goto(addr556);
                                                                     }
                                                                     §§goto(addr584);
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr482);
                                                         }
                                                      }
                                                   }
                                                }
                                                §§goto(addr480);
                                             }
                                          }
                                          addr444:
                                          §§push(this.harvestProgress);
                                          if(_loc4_)
                                          {
                                             §§push(true);
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr480);
                                          }
                                          addr463:
                                          §§pop().data = param1.timerVo;
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§goto(addr480);
                                          }
                                          §§goto(addr602);
                                       }
                                       §§pop().activeTimer = §§pop();
                                       if(_loc4_)
                                       {
                                          §§push(this.harvestProgress);
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§goto(addr463);
                                          }
                                       }
                                       §§goto(addr729);
                                    }
                                    §§goto(addr480);
                                 }
                              }
                              §§goto(addr319);
                           }
                           addr248:
                           §§pop();
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§push(param1.emergencyStatus);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push(EmergencyConstants.EMERGENCY_STATUS_FAIL);
                                 if(_loc4_ || _loc2_)
                                 {
                                    addr274:
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§push(§§pop());
                                       if(!_loc3_)
                                       {
                                          §§goto(addr285);
                                       }
                                       §§goto(addr574);
                                    }
                                    §§goto(addr573);
                                 }
                              }
                              §§goto(addr432);
                           }
                           §§goto(addr480);
                        }
                        §§goto(addr565);
                     }
                     §§goto(addr681);
                  }
                  §§push(this.harvestProgress);
                  if(_loc4_ || Boolean(param1))
                  {
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§goto(addr352);
                        }
                        §§goto(addr584);
                     }
                     §§goto(addr491);
                  }
                  §§goto(addr368);
               }
               §§goto(addr326);
               §§push(this.splitter);
            }
            §§push(this.infoLabel);
            if(!_loc3_)
            {
               §§push(true);
               if(_loc4_ || Boolean(param1))
               {
                  §§push(§§pop());
                  if(_loc4_ || _loc3_)
                  {
                     _loc2_ = §§pop();
                     addr159:
                     if(!_loc3_)
                     {
                        §§pop().visible = §§pop();
                        if(!_loc3_)
                        {
                           §§push(_loc2_);
                           if(!_loc3_)
                           {
                              if(!_loc3_)
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push(param1.emergencyStatus);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§push(EmergencyConstants.EMERGENCY_STATUS_FAIL);
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(_loc4_ || _loc3_)
                                          {
                                             §§push(§§pop());
                                             if(!_loc3_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§pop();
                                                      if(_loc4_)
                                                      {
                                                         §§push(param1.damageData);
                                                         if(!_loc3_)
                                                         {
                                                            §§push(§§pop().amountNeeded);
                                                            if(_loc4_ || Boolean(param1))
                                                            {
                                                               §§push(0);
                                                               if(_loc4_)
                                                               {
                                                                  §§push(§§pop() == §§pop());
                                                                  if(_loc3_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr584);
                                                         }
                                                         §§goto(addr305);
                                                      }
                                                      §§goto(addr322);
                                                   }
                                                   §§goto(addr573);
                                                }
                                                if(§§pop())
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      addr154:
                                                      §§push(this.infoLabel);
                                                      §§push(this.infoLabel);
                                                   }
                                                   §§goto(addr352);
                                                }
                                                §§goto(addr170);
                                             }
                                             §§goto(addr240);
                                          }
                                          §§goto(addr248);
                                       }
                                       §§goto(addr274);
                                    }
                                    §§goto(addr556);
                                 }
                                 §§goto(addr632);
                              }
                              addr162:
                              §§pop().includeInLayout = §§pop();
                              if(_loc4_ || Boolean(this))
                              {
                                 §§goto(addr170);
                              }
                              §§goto(addr444);
                           }
                           addr161:
                           §§goto(addr162);
                        }
                        addr160:
                        §§goto(addr161);
                        §§push(_loc2_);
                     }
                     §§pop().visible = §§pop();
                     §§goto(addr160);
                  }
                  addr158:
                  _loc2_ = §§pop();
                  §§goto(addr159);
               }
               addr157:
               §§goto(addr158);
               §§push(§§pop());
            }
            §§goto(addr157);
            §§push(false);
         }
         §§push(this.infoLabel);
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().text = param1.infoText;
            if(!_loc3_)
            {
               §§push(this.infoLabel);
               if(_loc3_ && Boolean(param1))
               {
               }
               §§goto(addr154);
            }
            §§goto(addr444);
         }
         §§goto(addr56);
      }
      
      private function updateTownHall(param1:FieldInfoLayerTownHallVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            §§push(this.infoLabel);
            if(_loc4_)
            {
               §§push(§§pop());
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                           §§pop();
                           if(_loc3_ && _loc3_)
                           {
                           }
                           addr99:
                           §§push(param1.levelText);
                           if(_loc4_ || _loc3_)
                           {
                              §§push("");
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc4_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc4_ || _loc2_)
                                    {
                                       addr127:
                                       §§push(§§pop());
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc4_ || _loc2_)
                                             {
                                                §§pop();
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   §§push(param1.levelText);
                                                   if(!(_loc3_ && _loc3_))
                                                   {
                                                      §§push(" ");
                                                      if(_loc4_ || Boolean(param1))
                                                      {
                                                      }
                                                      addr453:
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc4_ || _loc3_)
                                                      {
                                                         addr461:
                                                         §§push(!§§pop());
                                                         if(!_loc3_)
                                                         {
                                                            addr464:
                                                            if(§§pop())
                                                            {
                                                               if(!_loc3_)
                                                               {
                                                                  addr467:
                                                                  §§push(this.flavourText);
                                                                  if(_loc4_ || Boolean(this))
                                                                  {
                                                                     §§pop().text = param1.flavourText;
                                                                     addr699:
                                                                     if(!_loc3_)
                                                                     {
                                                                        §§push(this.flavourText);
                                                                        if(_loc3_ && _loc2_)
                                                                        {
                                                                        }
                                                                        addr562:
                                                                        var _loc2_:*;
                                                                        §§pop().visible = _loc2_ = false;
                                                                        addr565:
                                                                        §§pop().includeInLayout = _loc2_;
                                                                        addr564:
                                                                        addr563:
                                                                        if(_loc3_)
                                                                        {
                                                                        }
                                                                        addr572:
                                                                        §§push(this.harvestProgress);
                                                                        if(_loc4_ || Boolean(this))
                                                                        {
                                                                           §§goto(addr732);
                                                                        }
                                                                        addr710:
                                                                        §§goto(addr712);
                                                                        §§push(this.harvestProgress);
                                                                        addr561:
                                                                        addr559:
                                                                        addr560:
                                                                     }
                                                                     §§push(this.harvestProgress);
                                                                     if(_loc4_)
                                                                     {
                                                                        §§goto(addr710);
                                                                     }
                                                                     §§goto(addr730);
                                                                  }
                                                                  §§push(this.flavourText);
                                                                  if(_loc4_ || Boolean(param1))
                                                                  {
                                                                     §§push(true);
                                                                     if(!(_loc3_ && _loc3_))
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(!(_loc3_ && Boolean(this)))
                                                                        {
                                                                           _loc2_ = §§pop();
                                                                           if(!(_loc3_ && Boolean(param1)))
                                                                           {
                                                                              §§pop().visible = §§pop();
                                                                              if(!(_loc3_ && _loc2_))
                                                                              {
                                                                                 §§push(_loc2_);
                                                                                 if(_loc4_ || Boolean(this))
                                                                                 {
                                                                                    if(!(_loc3_ && Boolean(this)))
                                                                                    {
                                                                                       §§pop().includeInLayout = §§pop();
                                                                                       if(!_loc3_)
                                                                                       {
                                                                                          addr550:
                                                                                          invalidateDisplayList();
                                                                                          if(_loc4_)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                       addr669:
                                                                                       §§push(param1.harvestProgress);
                                                                                       if(!_loc3_)
                                                                                       {
                                                                                          §§push(§§pop().targetTime);
                                                                                          if(_loc4_ || Boolean(param1))
                                                                                          {
                                                                                             §§push(§§pop());
                                                                                             if(_loc4_)
                                                                                             {
                                                                                                addr685:
                                                                                                §§push(§§pop());
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr695);
                                                                                    }
                                                                                    §§goto(addr572);
                                                                                 }
                                                                                 §§goto(addr565);
                                                                              }
                                                                              §§goto(addr564);
                                                                           }
                                                                           §§goto(addr563);
                                                                        }
                                                                        §§goto(addr562);
                                                                     }
                                                                     §§goto(addr561);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr559);
                                                                  }
                                                               }
                                                               addr598:
                                                               §§push(this.harvestProgress);
                                                               if(_loc4_)
                                                               {
                                                                  §§goto(addr712);
                                                               }
                                                               §§goto(addr730);
                                                            }
                                                            else
                                                            {
                                                               §§push(this.flavourText);
                                                            }
                                                            §§goto(addr562);
                                                            §§push(this.flavourText);
                                                         }
                                                         §§pop();
                                                         if(!_loc3_)
                                                         {
                                                            §§goto(addr695);
                                                         }
                                                         §§goto(addr699);
                                                      }
                                                      §§push(§§pop());
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         addr655:
                                                         §§push(§§pop());
                                                         if(_loc3_ && Boolean(param1))
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr685);
                                                   }
                                                   addr422:
                                                   §§push("");
                                                   if(!_loc3_)
                                                   {
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc4_)
                                                      {
                                                         §§push(!§§pop());
                                                         if(_loc3_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr461);
                                                   }
                                                   §§goto(addr453);
                                                }
                                                invalidateDisplayList();
                                                if(!_loc3_)
                                                {
                                                   §§goto(addr562);
                                                }
                                                §§goto(addr669);
                                             }
                                             addr666:
                                             §§pop();
                                             if(!_loc3_)
                                             {
                                                §§goto(addr669);
                                             }
                                             §§goto(addr699);
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(!_loc3_)
                                          {
                                             §§goto(addr666);
                                          }
                                       }
                                       §§goto(addr685);
                                    }
                                    addr394:
                                    §§push(§§pop());
                                    if(!(_loc3_ && Boolean(param1)))
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             §§pop();
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                §§push(param1.flavourText);
                                                if(!_loc3_)
                                                {
                                                   §§goto(addr422);
                                                }
                                                addr452:
                                                §§goto(addr453);
                                                §§push(" ");
                                             }
                                             §§goto(addr598);
                                          }
                                          §§goto(addr461);
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          addr442:
                                          §§pop();
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             addr450:
                                             §§goto(addr452);
                                             §§push(param1.flavourText);
                                          }
                                          §§goto(addr637);
                                       }
                                       §§goto(addr655);
                                    }
                                    §§goto(addr464);
                                 }
                                 §§goto(addr696);
                              }
                              §§push(§§pop() == §§pop());
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(!§§pop());
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr394);
                              }
                              §§goto(addr442);
                           }
                           addr377:
                           §§push(§§pop() == null);
                           if(_loc4_ || _loc2_)
                           {
                              §§push(!§§pop());
                              if(_loc4_ || _loc3_)
                              {
                                 §§goto(addr394);
                              }
                           }
                           §§goto(addr461);
                        }
                        if(§§pop())
                        {
                           if(!(_loc3_ && _loc2_))
                           {
                              §§push(this.infoLabel);
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr467);
                        }
                        else
                        {
                           §§push(this.infoLabel);
                        }
                        addr316:
                        this.infoLabel.visible = _loc2_ = false;
                        addr319:
                        §§pop().includeInLayout = _loc2_;
                        if(_loc4_ || _loc2_)
                        {
                           addr334:
                           this.splitter.visible = _loc2_ = false;
                           addr337:
                           this.splitter.includeInLayout = _loc2_;
                           if(_loc4_)
                           {
                              invalidateDisplayList();
                              if(_loc4_ || Boolean(this))
                              {
                                 addr349:
                                 §§push(this.flavourText);
                                 if(_loc4_ || _loc2_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§push(param1.flavourText);
                                          if(_loc4_)
                                          {
                                             §§goto(addr377);
                                          }
                                          §§goto(addr422);
                                       }
                                    }
                                    §§goto(addr562);
                                 }
                                 §§goto(addr467);
                              }
                              §§goto(addr637);
                           }
                           §§goto(addr598);
                        }
                        §§goto(addr450);
                        addr315:
                        addr314:
                        addr311:
                        addr313:
                     }
                     addr59:
                     if(§§pop())
                     {
                        if(_loc4_ || _loc2_)
                        {
                           §§push(param1.levelText);
                           if(!(_loc3_ && _loc2_))
                           {
                              §§push(null);
                              if(!_loc3_)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(!_loc3_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc4_)
                                    {
                                       §§push(§§pop());
                                       if(_loc4_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc4_)
                                             {
                                                §§pop();
                                                if(!(_loc3_ && Boolean(param1)))
                                                {
                                                   §§goto(addr99);
                                                }
                                                addr308:
                                             }
                                          }
                                       }
                                       §§goto(addr127);
                                    }
                                    §§goto(addr666);
                                 }
                                 §§goto(addr696);
                              }
                           }
                           §§goto(addr99);
                        }
                        §§goto(addr695);
                     }
                     §§goto(addr349);
                  }
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr461);
                     }
                  }
                  addr696:
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr699);
                     }
                  }
                  addr732:
                  if(§§pop())
                  {
                     addr730:
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr712:
                        §§push(this.harvestProgress);
                        if(_loc4_)
                        {
                           §§pop().data = param1.harvestProgress;
                           if(_loc4_)
                           {
                           }
                           addr695:
                           §§push(Boolean(param1.harvestProgress.cycleLength));
                        }
                        §§push(this.harvestProgress);
                        if(_loc4_)
                        {
                           §§push(false);
                           if(!_loc3_)
                           {
                              §§push(§§pop());
                              if(_loc4_)
                              {
                                 _loc2_ = §§pop();
                                 addr715:
                                 if(!_loc3_)
                                 {
                                    §§pop().visible = §§pop();
                                    if(_loc4_ || _loc3_)
                                    {
                                       §§push(_loc2_);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          if(!_loc3_)
                                          {
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc4_)
                                             {
                                                addr637:
                                                §§push(param1.showHarvestProgress);
                                                if(_loc4_ || Boolean(this))
                                                {
                                                }
                                             }
                                          }
                                          addr720:
                                          §§pop().includeInLayout = §§pop();
                                          if(_loc4_ || Boolean(this))
                                          {
                                          }
                                       }
                                       addr717:
                                       if(!_loc3_)
                                       {
                                          §§goto(addr720);
                                       }
                                       §§pop().activeTimer = §§pop();
                                    }
                                    addr716:
                                    §§goto(addr717);
                                    §§push(_loc2_);
                                 }
                                 §§pop().visible = §§pop();
                                 §§goto(addr716);
                              }
                              addr714:
                              _loc2_ = §§pop();
                              §§goto(addr715);
                           }
                           addr713:
                           §§goto(addr714);
                           §§push(§§pop());
                        }
                        §§goto(addr713);
                        §§push(true);
                     }
                     §§goto(addr717);
                     §§push(this.harvestProgress);
                     §§push(true);
                  }
                  return;
               }
               §§push(§§pop());
               if(!_loc3_)
               {
                  §§goto(addr394);
               }
               §§goto(addr127);
            }
            §§pop().text = param1.levelText;
            if(!_loc3_)
            {
               §§push(this.infoLabel);
               if(!_loc3_)
               {
                  §§push(this.infoLabel);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(true);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(§§pop());
                        if(!_loc3_)
                        {
                           _loc2_ = §§pop();
                           if(_loc4_)
                           {
                              §§pop().visible = §§pop();
                              if(!_loc3_)
                              {
                                 §§push(_loc2_);
                                 if(_loc4_ || _loc2_)
                                 {
                                    if(!_loc3_)
                                    {
                                       §§pop().includeInLayout = §§pop();
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§push(this.splitter);
                                          if(_loc4_)
                                          {
                                             addr249:
                                             §§push(this.splitter);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                §§push(true);
                                                if(_loc4_ || Boolean(param1))
                                                {
                                                   §§push(§§pop());
                                                   if(!(_loc3_ && _loc2_))
                                                   {
                                                      _loc2_ = §§pop();
                                                      if(!_loc3_)
                                                      {
                                                         §§pop().visible = §§pop();
                                                         if(!(_loc3_ && _loc3_))
                                                         {
                                                            §§push(_loc2_);
                                                            if(!(_loc3_ && Boolean(param1)))
                                                            {
                                                               if(_loc4_)
                                                               {
                                                                  §§pop().includeInLayout = §§pop();
                                                                  if(_loc4_ || _loc3_)
                                                                  {
                                                                     invalidateDisplayList();
                                                                     if(!_loc3_)
                                                                     {
                                                                        §§goto(addr308);
                                                                     }
                                                                     §§goto(addr637);
                                                                  }
                                                                  §§goto(addr712);
                                                               }
                                                               §§goto(addr598);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr337);
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr334);
                                       }
                                       §§goto(addr550);
                                    }
                                    §§goto(addr450);
                                 }
                              }
                           }
                           §§goto(addr319);
                        }
                        §§goto(addr316);
                     }
                     §§goto(addr315);
                  }
                  §§goto(addr314);
               }
               else
               {
                  §§goto(addr311);
               }
            }
            §§goto(addr349);
         }
         §§push(this.splitter);
         if(!_loc3_)
         {
            §§push(§§pop());
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr59);
            }
            §§goto(addr442);
         }
         §§goto(addr249);
      }
      
      private function updateConstruction(param1:FieldInfoLayerConstructionVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            §§push(this.infoLabel);
            if(_loc4_)
            {
               if(§§pop())
               {
                  addr250:
                  if(_loc4_)
                  {
                     §§push(this.infoLabel);
                  }
                  if(param1.miniLayerVo)
                  {
                     if(!_loc3_)
                     {
                        addr255:
                        §§push(this.buildCostsComponent);
                        if(_loc4_)
                        {
                           §§pop().data = param1.miniLayerVo;
                           if(_loc4_)
                           {
                              addr264:
                              §§push(this.buildCostsComponent);
                              if(_loc3_ && Boolean(this))
                              {
                                 addr325:
                                 §§push(this.buildCostsComponent);
                                 if(_loc4_ || _loc2_)
                                 {
                                    addr334:
                                    §§push(true);
                                    if(_loc4_ || Boolean(this))
                                    {
                                       §§push(§§pop());
                                       if(!_loc3_)
                                       {
                                          var _loc2_:* = §§pop();
                                          addr392:
                                          if(_loc4_)
                                          {
                                             addr348:
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc4_)
                                             {
                                                addr351:
                                                §§push(_loc2_);
                                                if(_loc4_ || _loc2_)
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      addr398:
                                                      if(!_loc3_)
                                                      {
                                                         addr365:
                                                         §§push(this.harvestProgress);
                                                         if(_loc4_ || Boolean(param1))
                                                         {
                                                            addr374:
                                                            if(§§pop().visible)
                                                            {
                                                               §§goto(addr569);
                                                            }
                                                         }
                                                         addr473:
                                                         addr475:
                                                         if(Boolean(§§pop().visible))
                                                         {
                                                            if(!(_loc3_ && _loc3_))
                                                            {
                                                               addr558:
                                                               §§push(this.splitter);
                                                               if(_loc4_ || _loc3_)
                                                               {
                                                                  addr492:
                                                                  §§push(this.splitter);
                                                                  if(_loc4_ || _loc3_)
                                                                  {
                                                                     §§push(true);
                                                                     if(!(_loc3_ && _loc2_))
                                                                     {
                                                                        addr561:
                                                                        §§push(§§pop());
                                                                        if(_loc4_ || Boolean(this))
                                                                        {
                                                                           _loc2_ = §§pop();
                                                                           if(_loc4_)
                                                                           {
                                                                              §§pop().visible = §§pop();
                                                                              if(_loc4_)
                                                                              {
                                                                                 §§push(_loc2_);
                                                                                 if(!_loc3_)
                                                                                 {
                                                                                    if(!_loc3_)
                                                                                    {
                                                                                       §§pop().includeInLayout = §§pop();
                                                                                       if(_loc4_ || Boolean(param1))
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr569);
                                                                                 }
                                                                                 §§goto(addr564);
                                                                              }
                                                                              §§goto(addr563);
                                                                           }
                                                                           addr562:
                                                                           addr563:
                                                                           addr564:
                                                                           §§pop().includeInLayout = §§pop();
                                                                           if(_loc4_)
                                                                           {
                                                                           }
                                                                           addr569:
                                                                           if(_loc4_)
                                                                           {
                                                                              addr378:
                                                                              §§push(this.buildCostsComponent);
                                                                              if(!(_loc3_ && Boolean(this)))
                                                                              {
                                                                                 §§push(this.buildCostsComponent);
                                                                              }
                                                                           }
                                                                           return;
                                                                           §§push(_loc2_);
                                                                        }
                                                                        §§pop().visible = §§pop();
                                                                        §§goto(addr562);
                                                                     }
                                                                     addr560:
                                                                     _loc2_ = §§pop();
                                                                     §§goto(addr561);
                                                                  }
                                                                  addr559:
                                                                  §§goto(addr560);
                                                                  §§push(§§pop());
                                                               }
                                                               §§goto(addr559);
                                                               §§push(false);
                                                            }
                                                            invalidateDisplayList();
                                                            if(_loc3_ && _loc3_)
                                                            {
                                                            }
                                                            §§goto(addr569);
                                                         }
                                                         else
                                                         {
                                                            §§push(this.splitter);
                                                         }
                                                         §§goto(addr558);
                                                         §§push(this.splitter);
                                                      }
                                                      §§push(this.splitter);
                                                      if(!(_loc3_ && _loc2_))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc4_ || Boolean(param1))
                                                            {
                                                               addr415:
                                                               §§push(this.buildCostsComponent);
                                                               if(_loc4_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc4_ || Boolean(this))
                                                                  {
                                                                     addr428:
                                                                     §§push(§§pop());
                                                                     if(_loc4_ || Boolean(param1))
                                                                     {
                                                                        addr464:
                                                                        if(§§pop())
                                                                        {
                                                                           addr468:
                                                                           if(_loc4_ || _loc3_)
                                                                           {
                                                                              addr444:
                                                                              §§pop();
                                                                              if(!(_loc3_ && _loc2_))
                                                                              {
                                                                                 addr452:
                                                                                 §§push(this.buildCostsComponent);
                                                                              }
                                                                           }
                                                                           §§pop();
                                                                           if(_loc4_)
                                                                           {
                                                                              addr471:
                                                                              §§goto(addr473);
                                                                              §§push(this.harvestProgress);
                                                                           }
                                                                        }
                                                                        §§push(§§pop());
                                                                     }
                                                                     if(!§§pop())
                                                                     {
                                                                        if(_loc4_)
                                                                        {
                                                                           §§goto(addr468);
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr475);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr569);
                                                      }
                                                      §§goto(addr492);
                                                   }
                                                   addr395:
                                                   §§pop().includeInLayout = §§pop();
                                                   if(_loc4_)
                                                   {
                                                      §§goto(addr398);
                                                   }
                                                   §§goto(addr415);
                                                }
                                                addr394:
                                                §§goto(addr395);
                                             }
                                             addr393:
                                             §§goto(addr394);
                                             §§push(_loc2_);
                                          }
                                          §§pop().visible = §§pop();
                                          §§goto(addr393);
                                       }
                                       addr391:
                                       _loc2_ = §§pop();
                                       §§goto(addr392);
                                    }
                                    addr390:
                                    §§goto(addr391);
                                    §§push(§§pop());
                                 }
                              }
                              §§goto(addr390);
                              §§push(false);
                           }
                        }
                        §§push(this.buildCostsComponent);
                        if(!_loc3_)
                        {
                           §§push(true);
                           if(_loc4_)
                           {
                              §§push(§§pop());
                              if(_loc4_)
                              {
                                 _loc2_ = §§pop();
                                 if(_loc4_ || _loc3_)
                                 {
                                    §§pop().includeInLayout = §§pop();
                                    if(!_loc3_)
                                    {
                                       §§push(_loc2_);
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          if(!_loc3_)
                                          {
                                             §§pop().visible = §§pop();
                                             if(_loc3_ && Boolean(this))
                                             {
                                             }
                                             §§goto(addr569);
                                          }
                                          §§goto(addr395);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr351);
                                    }
                                    §§goto(addr351);
                                 }
                                 else
                                 {
                                    §§goto(addr348);
                                 }
                              }
                              §§goto(addr391);
                           }
                        }
                        else
                        {
                           §§goto(addr334);
                        }
                        §§goto(addr334);
                     }
                     §§goto(addr365);
                  }
                  else
                  {
                     §§push(this.buildCostsComponent);
                     if(!_loc3_)
                     {
                        §§goto(addr325);
                     }
                  }
                  §§push(§§pop().visible);
                  if(_loc4_ || Boolean(this))
                  {
                     §§goto(addr464);
                  }
                  §§goto(addr365);
               }
               addr40:
               §§push(this.harvestProgress);
               if(_loc4_)
               {
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(param1.harvestProgressVo);
                        if(!_loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 §§push(this.harvestProgress);
                                 if(!_loc3_)
                                 {
                                    §§pop().data = param1.harvestProgressVo;
                                    if(_loc4_ || Boolean(param1))
                                    {
                                    }
                                 }
                                 §§goto(addr374);
                              }
                              §§goto(addr569);
                           }
                           §§push(param1.harvestProgressVo);
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§push(§§pop().waitingForStart);
                              if(_loc4_)
                              {
                                 §§push(!§§pop());
                                 if(_loc4_)
                                 {
                                    §§push(§§pop());
                                    if(_loc3_)
                                    {
                                    }
                                    addr142:
                                    if(§§pop())
                                    {
                                       if(!(_loc3_ && Boolean(param1)))
                                       {
                                          addr150:
                                          §§push(this.harvestProgress);
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§push(this.harvestProgress);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                §§push(true);
                                                if(_loc4_)
                                                {
                                                   addr223:
                                                   §§push(§§pop());
                                                   if(!_loc3_)
                                                   {
                                                      _loc2_ = §§pop();
                                                      if(!(_loc3_ && Boolean(param1)))
                                                      {
                                                         §§pop().visible = §§pop();
                                                         if(!_loc3_)
                                                         {
                                                            §§push(_loc2_);
                                                            if(!_loc3_)
                                                            {
                                                               if(_loc4_ || Boolean(this))
                                                               {
                                                                  §§pop().includeInLayout = §§pop();
                                                                  if(_loc4_ || _loc3_)
                                                                  {
                                                                     invalidateDisplayList();
                                                                     if(_loc3_ && Boolean(param1))
                                                                     {
                                                                        addr229:
                                                                        invalidateDisplayList();
                                                                        if(_loc3_)
                                                                        {
                                                                        }
                                                                     }
                                                                     §§goto(addr378);
                                                                  }
                                                                  §§goto(addr264);
                                                               }
                                                               §§goto(addr255);
                                                            }
                                                            addr226:
                                                            §§pop().includeInLayout = §§pop();
                                                            if(!_loc3_)
                                                            {
                                                               §§goto(addr229);
                                                            }
                                                            §§goto(addr255);
                                                         }
                                                         addr225:
                                                         §§goto(addr226);
                                                      }
                                                      addr224:
                                                      §§goto(addr225);
                                                      §§push(_loc2_);
                                                   }
                                                   §§pop().visible = §§pop();
                                                   §§goto(addr224);
                                                }
                                                addr222:
                                                _loc2_ = §§pop();
                                                §§goto(addr223);
                                             }
                                             addr221:
                                             §§goto(addr222);
                                             §§push(§§pop());
                                          }
                                          else
                                          {
                                             addr218:
                                             §§push(this.harvestProgress);
                                          }
                                          §§goto(addr221);
                                          §§push(false);
                                       }
                                       §§goto(addr452);
                                    }
                                    else
                                    {
                                       §§push(this.harvestProgress);
                                       if(_loc4_)
                                       {
                                          §§goto(addr218);
                                       }
                                    }
                                    §§goto(addr374);
                                 }
                                 §§goto(addr444);
                              }
                              §§push(§§pop());
                              if(!(_loc3_ && _loc3_))
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc3_)
                                    {
                                       §§pop();
                                       if(_loc4_)
                                       {
                                          §§push(param1.harvestProgressVo);
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                       §§goto(addr471);
                                    }
                                    §§goto(addr428);
                                 }
                                 addr117:
                                 §§push(§§pop());
                                 if(_loc4_ || Boolean(param1))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc4_)
                                       {
                                          §§pop();
                                          if(_loc4_)
                                          {
                                             §§push(param1.harvestProgressVo);
                                          }
                                          §§goto(addr471);
                                       }
                                    }
                                    §§goto(addr142);
                                 }
                              }
                              §§goto(addr428);
                           }
                           addr134:
                           §§push(Boolean(§§pop().cycleLength));
                           if(_loc4_ || _loc2_)
                           {
                              §§goto(addr142);
                           }
                           §§goto(addr468);
                        }
                        §§push(§§pop().targetTime);
                        if(_loc4_)
                        {
                           §§push(§§pop());
                           if(!_loc3_)
                           {
                              §§goto(addr117);
                           }
                           §§goto(addr464);
                        }
                        §§goto(addr134);
                     }
                     §§goto(addr365);
                  }
                  §§push(this.buildCostsComponent);
                  if(!(_loc3_ && _loc3_))
                  {
                     if(§§pop())
                     {
                        if(!(_loc3_ && _loc2_))
                        {
                           §§goto(addr250);
                        }
                        §§goto(addr452);
                     }
                     §§goto(addr398);
                  }
                  §§goto(addr325);
               }
               §§goto(addr365);
            }
            §§pop().text = param1.stepLabel;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr40);
            }
            §§goto(addr150);
         }
         invalidateDisplayList();
         §§goto(addr569);
      }
      
      private function updateBoulder(param1:FieldInfoLayerBoulderVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(this.outcomeList)
            {
               if(_loc4_ || _loc3_)
               {
                  this.outcomeList.dataProvider = param1.costData;
                  if(_loc4_)
                  {
                     this.outcomeList.includeInLayout = this.outcomeList.visible = true;
                  }
               }
            }
         }
      }
      
      private function updateCitySquare(param1:FieldInfoLayerCitySquareVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(this.infoLabel);
            if(!_loc3_)
            {
               addr35:
               if(§§pop())
               {
                  addr187:
                  if(_loc4_)
                  {
                     §§push(this.infoLabel);
                  }
                  §§push(this.harvestProgress);
                  if(_loc4_)
                  {
                     §§push(true);
                     if(_loc4_ || Boolean(param1))
                     {
                        §§pop().revertFlow = §§pop();
                        if(_loc4_)
                        {
                           §§push(this.harvestProgress);
                           if(!_loc3_)
                           {
                              §§pop().data = param1.harvestProgress;
                              if(_loc4_ || Boolean(param1))
                              {
                              }
                              addr351:
                              return;
                              addr303:
                           }
                           addr258:
                           §§push(this.harvestProgress);
                           if(_loc4_ || _loc3_)
                           {
                              §§push(false);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                    var _loc2_:* = §§pop();
                                    if(_loc4_ || Boolean(this))
                                    {
                                       §§pop().visible = §§pop();
                                       if(_loc4_ || Boolean(param1))
                                       {
                                          §§push(_loc2_);
                                          if(!_loc3_)
                                          {
                                             if(_loc3_)
                                             {
                                                addr339:
                                                §§pop().includeInLayout = §§pop();
                                                if(!(_loc3_ && Boolean(param1)))
                                                {
                                                   addr347:
                                                   §§push(this.harvestProgress);
                                                }
                                             }
                                             §§goto(addr351);
                                          }
                                          addr350:
                                          §§pop().activeTimer = §§pop();
                                          §§goto(addr351);
                                       }
                                       addr336:
                                       if(_loc4_)
                                       {
                                          §§goto(addr339);
                                       }
                                       §§goto(addr350);
                                    }
                                    addr335:
                                    §§goto(addr336);
                                    §§push(_loc2_);
                                 }
                              }
                              else
                              {
                                 addr332:
                                 §§push(§§pop());
                              }
                              _loc2_ = §§pop();
                           }
                           else
                           {
                              addr310:
                              this.harvestProgress.revertFlow = _loc2_ = true;
                              §§push(_loc2_);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§goto(addr332);
                              }
                           }
                           §§pop().visible = §§pop();
                           §§goto(addr335);
                        }
                        addr216:
                        §§push(param1.eventState);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           addr225:
                           addr227:
                           §§push(§§pop() == CitySquareFieldObjectVo.NONE);
                           if(_loc4_)
                           {
                              addr230:
                              if(!§§pop())
                              {
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    addr239:
                                    §§pop();
                                    addr254:
                                    if(!_loc3_)
                                    {
                                       addr242:
                                       §§push(param1.eventState);
                                    }
                                    §§push(this.harvestProgress);
                                    if(!_loc3_)
                                    {
                                       §§goto(addr258);
                                    }
                                    else
                                    {
                                       addr308:
                                       §§push(this.harvestProgress);
                                    }
                                    §§goto(addr310);
                                 }
                              }
                           }
                           addr246:
                           if(§§pop())
                           {
                              if(_loc4_ || Boolean(param1))
                              {
                                 §§goto(addr254);
                              }
                              §§goto(addr351);
                           }
                           else
                           {
                              §§push(this.harvestProgress);
                              if(_loc4_)
                              {
                                 §§goto(addr308);
                              }
                           }
                        }
                        addr245:
                        §§goto(addr246);
                        §§push(§§pop() == null);
                     }
                     §§pop().includeInLayout = §§pop();
                     if(_loc4_)
                     {
                        §§goto(addr303);
                     }
                     §§goto(addr351);
                  }
                  §§goto(addr350);
                  §§push(true);
               }
               §§push(this.splitter);
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        addr47:
                        §§push(param1.eventState);
                        if(!_loc3_)
                        {
                           §§push(CitySquareFieldObjectVo.NONE);
                           if(!_loc3_)
                           {
                              §§push(§§pop() == §§pop());
                              if(!_loc3_)
                              {
                                 §§push(§§pop());
                                 if(_loc4_ || _loc2_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          §§pop();
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§push(param1.eventState);
                                             if(_loc4_ || Boolean(param1))
                                             {
                                             }
                                             §§goto(addr225);
                                          }
                                          §§goto(addr347);
                                       }
                                       §§goto(addr230);
                                    }
                                    addr92:
                                    if(§§pop())
                                    {
                                       if(_loc3_ && Boolean(param1))
                                       {
                                       }
                                       §§goto(addr242);
                                    }
                                    else
                                    {
                                       §§push(this.splitter);
                                    }
                                    addr157:
                                    this.splitter.visible = _loc2_ = true;
                                    §§pop().includeInLayout = _loc2_;
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr254);
                                    addr156:
                                    addr154:
                                    addr155:
                                    addr152:
                                 }
                                 §§goto(addr230);
                              }
                              §§goto(addr239);
                           }
                           §§goto(addr227);
                        }
                        §§push(null);
                        if(!_loc3_)
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc4_)
                           {
                              §§goto(addr92);
                           }
                           §§goto(addr230);
                        }
                        §§goto(addr245);
                     }
                     addr149:
                  }
                  §§push(this.harvestProgress);
                  if(_loc4_)
                  {
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           if(param1.harvestProgress)
                           {
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§goto(addr187);
                              }
                              §§goto(addr239);
                           }
                        }
                        §§goto(addr216);
                     }
                     §§goto(addr351);
                  }
                  §§goto(addr258);
               }
               §§push(this.splitter);
               if(_loc4_)
               {
                  §§push(false);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(§§pop());
                     if(!_loc3_)
                     {
                        _loc2_ = §§pop();
                        if(_loc4_ || Boolean(param1))
                        {
                           §§pop().visible = §§pop();
                           if(_loc4_)
                           {
                              §§push(_loc2_);
                              if(!_loc3_)
                              {
                                 if(_loc4_ || Boolean(param1))
                                 {
                                    §§pop().includeInLayout = §§pop();
                                    if(_loc4_)
                                    {
                                       §§goto(addr149);
                                    }
                                    §§goto(addr351);
                                 }
                                 §§goto(addr239);
                              }
                           }
                        }
                        §§goto(addr92);
                     }
                     §§goto(addr157);
                  }
                  §§goto(addr156);
               }
               else
               {
                  §§goto(addr154);
               }
            }
            §§pop().text = param1.eventLabel;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr35);
            }
            §§goto(addr47);
         }
         §§push(this.splitter);
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr35);
         }
         else
         {
            §§goto(addr152);
         }
      }
      
      private function updateExpansion(param1:FieldInfoLayerExpansionVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§push(this.expansionComponent);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr44);
            }
            §§goto(addr42);
         }
         addr42:
         §§pop().data = param1;
         addr44:
         this.expansionComponent;
      }
      
      private function updatePowerPlant(param1:FieldInfoLayerPowerPlantVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.modifierValueComponent);
            if(_loc2_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr44);
            }
            §§goto(addr41);
         }
         addr41:
         §§pop().data = param1.modifierValueVo;
         addr44:
         this.modifierValueComponent;
      }
      
      private function updateDecoration(param1:FieldInfoLayerDecorationVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§push(this.modifierValueComponent);
            if(_loc2_ || _loc3_)
            {
               if(§§pop())
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr49);
            }
            §§goto(addr46);
         }
         addr46:
         §§pop().data = param1.modifierValueVo;
         addr49:
         this.modifierValueComponent;
      }
      
      private function updateShop(param1:FieldInfoLayerShopVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc2_)
         {
            §§push(this.needsList);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(param1.moveInMode);
                     if(!_loc4_)
                     {
                        if(§§pop())
                        {
                           if(_loc4_ && _loc2_)
                           {
                           }
                           addr154:
                           §§push(param1.moveInMode);
                        }
                        else
                        {
                           §§push(this.needsList);
                           if(!(_loc4_ && _loc3_))
                           {
                              addr103:
                              §§pop().dataProvider = param1.residentialNeedVoList;
                              §§goto(addr303);
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                           addr232:
                           §§push(this.modifierValueComponent);
                           if(!_loc4_)
                           {
                              §§push(this.modifierValueComponent);
                              if(!_loc4_)
                              {
                                 §§push(false);
                                 if(_loc3_ || _loc3_)
                                 {
                                    addr235:
                                    §§push(§§pop());
                                    if(_loc3_ || _loc3_)
                                    {
                                       var _loc2_:* = §§pop();
                                       if(_loc3_)
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             §§push(_loc2_);
                                             if(!_loc4_)
                                             {
                                                if(!_loc4_)
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(!(_loc4_ && _loc2_))
                                                   {
                                                      addr208:
                                                   }
                                                }
                                             }
                                             addr238:
                                             §§pop().visible = §§pop();
                                             if(_loc4_ && Boolean(this))
                                             {
                                             }
                                          }
                                          addr237:
                                          §§goto(addr238);
                                       }
                                       addr236:
                                       §§goto(addr237);
                                       §§push(_loc2_);
                                    }
                                    §§pop().includeInLayout = §§pop();
                                    §§goto(addr236);
                                 }
                                 addr234:
                                 _loc2_ = §§pop();
                                 §§goto(addr235);
                              }
                              addr233:
                              §§goto(addr234);
                              §§push(§§pop());
                           }
                           §§goto(addr233);
                           §§push(true);
                        }
                        invalidateDisplayList();
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr255);
                        }
                     }
                     else
                     {
                        §§push(this.modifierValueComponent);
                        if(_loc3_ || Boolean(param1))
                        {
                           §§pop().data = param1.modifierValueVo;
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(this.modifierValueComponent);
                           }
                        }
                     }
                     addr230:
                     §§goto(addr232);
                     §§push(this.modifierValueComponent);
                  }
                  §§push(this.needsList);
                  if(!_loc4_)
                  {
                     addr117:
                     §§push(this.needsList);
                     if(_loc3_ || _loc2_)
                     {
                        §§push(false);
                        if(_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc3_)
                           {
                              _loc2_ = §§pop();
                              addr120:
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§push(_loc2_);
                                    if(_loc3_)
                                    {
                                       if(_loc3_)
                                       {
                                          §§pop().visible = §§pop();
                                          if(!(_loc4_ && Boolean(param1)))
                                          {
                                             addr131:
                                             invalidateDisplayList();
                                             if(_loc3_ || Boolean(this))
                                             {
                                             }
                                             §§goto(addr267);
                                          }
                                          else
                                          {
                                             §§goto(addr113);
                                          }
                                       }
                                       addr123:
                                       §§pop().visible = §§pop();
                                       if(!(_loc4_ && Boolean(param1)))
                                       {
                                          §§goto(addr131);
                                       }
                                       §§goto(addr208);
                                    }
                                    addr122:
                                    §§goto(addr123);
                                 }
                                 addr121:
                                 §§goto(addr122);
                                 §§push(_loc2_);
                              }
                              §§pop().includeInLayout = §§pop();
                              §§goto(addr121);
                           }
                           addr119:
                           _loc2_ = §§pop();
                           §§goto(addr120);
                        }
                        addr118:
                        §§goto(addr119);
                        §§push(§§pop());
                     }
                     §§goto(addr118);
                     §§push(true);
                  }
                  else
                  {
                     §§goto(addr103);
                  }
                  §§goto(addr103);
               }
               §§push(this.modifierValueComponent);
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§goto(addr154);
                     }
                     §§goto(addr267);
                  }
                  addr255:
                  §§push(this.splitter);
                  if(!_loc4_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           addr267:
                           §§push(this.splitter);
                        }
                     }
                     §§goto(addr303);
                  }
                  §§push(this.splitter);
                  §§push(param1.moveInMode);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(!§§pop());
                  }
                  §§pop().visible = §§pop().includeInLayout = §§pop();
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr303:
                  if(!(_loc4_ && _loc3_))
                  {
                     addr113:
                     §§push(this.needsList);
                  }
                  return;
               }
               §§goto(addr230);
            }
            §§goto(addr117);
            §§push(this.needsList);
         }
         invalidateDisplayList();
         §§goto(addr103);
      }
      
      private function updateProduction(param1:FieldInfoLayerProductionVo) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:ArrayList = null;
         if(_loc5_ || _loc3_)
         {
            §§push(this.harvestProgress);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(this.harvestProgress);
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        §§pop().data = param1.harvestProgressVo;
                        if(!_loc4_)
                        {
                           §§push(param1.harvestProgressVo);
                           if(_loc5_)
                           {
                              §§push(§§pop().waitingForStart);
                              if(_loc5_)
                              {
                                 §§push(!§§pop());
                                 if(_loc5_ || Boolean(param1))
                                 {
                                    §§push(§§pop());
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       §§push(§§pop());
                                       if(!_loc4_)
                                       {
                                          if(§§pop())
                                          {
                                             if(!_loc4_)
                                             {
                                                §§pop();
                                                if(_loc5_ || Boolean(_loc2_))
                                                {
                                                   §§push(param1.harvestProgressVo);
                                                   if(_loc4_)
                                                   {
                                                   }
                                                   addr137:
                                                   §§push(§§pop().cycleLength);
                                                   if(_loc5_)
                                                   {
                                                      addr140:
                                                      §§push(§§pop());
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         addr148:
                                                         if(§§pop())
                                                         {
                                                            if(_loc5_)
                                                            {
                                                            }
                                                            addr289:
                                                            §§push(param1.harvestProgressVo);
                                                            if(_loc5_)
                                                            {
                                                               addr293:
                                                               §§push(§§pop().targetTime);
                                                               if(!(_loc4_ && _loc3_))
                                                               {
                                                                  §§goto(addr396);
                                                               }
                                                            }
                                                            §§push(§§pop().cycleLength);
                                                         }
                                                         else
                                                         {
                                                            §§push(this.harvestProgress);
                                                         }
                                                         var _loc3_:*;
                                                         this.harvestProgress.visible = _loc3_ = false;
                                                         §§pop().includeInLayout = _loc3_;
                                                         if(!(_loc4_ && Boolean(_loc2_)))
                                                         {
                                                            invalidateDisplayList();
                                                            if(_loc5_ || Boolean(this))
                                                            {
                                                            }
                                                            §§goto(addr396);
                                                         }
                                                         §§goto(addr289);
                                                      }
                                                   }
                                                   addr326:
                                                   if(§§pop())
                                                   {
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      addr373:
                                                      invalidateDisplayList();
                                                      if(_loc5_ || _loc3_)
                                                      {
                                                      }
                                                      §§goto(addr400);
                                                   }
                                                   else
                                                   {
                                                      §§push(this.splitter);
                                                   }
                                                   addr390:
                                                   this.splitter.visible = _loc3_ = false;
                                                   addr393:
                                                   §§pop().includeInLayout = _loc3_;
                                                   if(!_loc4_)
                                                   {
                                                      §§goto(addr396);
                                                   }
                                                   §§goto(addr400);
                                                   addr389:
                                                   addr388:
                                                   addr385:
                                                   addr387:
                                                }
                                                §§push(this.splitter);
                                                if(_loc5_)
                                                {
                                                   addr333:
                                                   §§push(this.splitter);
                                                   if(!_loc4_)
                                                   {
                                                      §§push(true);
                                                      if(_loc5_ || Boolean(this))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc5_)
                                                         {
                                                            _loc3_ = §§pop();
                                                            if(_loc5_)
                                                            {
                                                               §§pop().visible = §§pop();
                                                               if(_loc5_ || Boolean(_loc2_))
                                                               {
                                                                  §§push(_loc3_);
                                                                  if(!_loc4_)
                                                                  {
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§pop().includeInLayout = §§pop();
                                                                        if(_loc5_ || _loc3_)
                                                                        {
                                                                           §§goto(addr373);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr396);
                                                                        }
                                                                        §§goto(addr314);
                                                                     }
                                                                     §§goto(addr400);
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr393);
                                                         }
                                                         §§goto(addr390);
                                                      }
                                                      §§goto(addr389);
                                                   }
                                                   §§goto(addr388);
                                                }
                                                else
                                                {
                                                   §§goto(addr385);
                                                }
                                             }
                                             addr275:
                                             §§push(§§pop());
                                             if(_loc5_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc5_ || _loc3_)
                                                   {
                                                   }
                                                   §§goto(addr326);
                                                }
                                                §§goto(addr310);
                                             }
                                          }
                                       }
                                       addr311:
                                       if(§§pop())
                                       {
                                          if(!_loc4_)
                                          {
                                             addr314:
                                             §§push(§§pop());
                                             if(_loc5_ || Boolean(this))
                                             {
                                                addr310:
                                                §§push(§§pop());
                                             }
                                             §§pop();
                                             if(_loc5_ || Boolean(_loc2_))
                                             {
                                                §§push(param1.harvestProgressVo);
                                             }
                                             invalidateDisplayList();
                                             if(_loc5_)
                                             {
                                                addr400:
                                                if(!this.outcomeList)
                                                {
                                                }
                                                §§goto(addr456);
                                             }
                                             _loc2_ = param1.imageTextValueVoArrayList;
                                             if(_loc5_ || Boolean(this))
                                             {
                                                this.outcomeList.dataProvider = _loc2_;
                                                if(!_loc4_)
                                                {
                                                   if(_loc2_)
                                                   {
                                                      if(!_loc4_)
                                                      {
                                                         this.outcomeList.includeInLayout = this.outcomeList.visible = true;
                                                         if(_loc4_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      this.outcomeList.includeInLayout = this.outcomeList.visible = false;
                                                   }
                                                }
                                             }
                                             addr456:
                                             return;
                                          }
                                       }
                                       §§goto(addr326);
                                    }
                                    §§pop();
                                    if(_loc5_)
                                    {
                                       §§goto(addr289);
                                    }
                                    §§goto(addr396);
                                 }
                                 addr109:
                                 §§push(§§pop());
                                 if(_loc5_ || Boolean(this))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc4_)
                                       {
                                          §§pop();
                                          if(!(_loc4_ && Boolean(_loc2_)))
                                          {
                                             §§push(param1.harvestProgressVo);
                                             if(_loc5_ || Boolean(_loc2_))
                                             {
                                                §§goto(addr137);
                                             }
                                             §§goto(addr293);
                                          }
                                       }
                                    }
                                    §§goto(addr148);
                                 }
                                 §§goto(addr311);
                              }
                              addr268:
                              §§push(!§§pop());
                              if(!_loc4_)
                              {
                                 §§push(§§pop());
                                 if(_loc5_)
                                 {
                                    §§goto(addr275);
                                 }
                              }
                              §§goto(addr310);
                           }
                           §§push(§§pop().targetTime);
                           if(!(_loc4_ && _loc3_))
                           {
                              §§push(§§pop());
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr109);
                              }
                              §§goto(addr268);
                           }
                           §§goto(addr140);
                        }
                        §§goto(addr400);
                     }
                     addr160:
                     §§push(this.harvestProgress);
                     if(_loc5_ || Boolean(param1))
                     {
                        §§push(true);
                        if(_loc5_)
                        {
                           §§push(§§pop());
                           if(!_loc4_)
                           {
                              _loc3_ = §§pop();
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§pop().visible = §§pop();
                                 if(_loc5_)
                                 {
                                    §§push(_loc3_);
                                    if(!_loc4_)
                                    {
                                       if(!_loc4_)
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(!_loc4_)
                                          {
                                             §§push(this.harvestProgress);
                                             if(_loc5_)
                                             {
                                             }
                                             §§goto(addr148);
                                          }
                                          addr261:
                                          §§push(param1.harvestProgressVo);
                                          if(!_loc4_)
                                          {
                                             §§push(§§pop().waitingForStart);
                                             if(_loc5_)
                                             {
                                                §§goto(addr268);
                                             }
                                             §§goto(addr310);
                                          }
                                          §§goto(addr289);
                                       }
                                       addr207:
                                       §§pop().activeTimer = §§pop();
                                       if(_loc5_ || Boolean(this))
                                       {
                                          invalidateDisplayList();
                                          if(_loc4_)
                                          {
                                          }
                                          §§goto(addr261);
                                       }
                                       §§goto(addr396);
                                    }
                                 }
                              }
                           }
                        }
                     }
                     §§goto(addr148);
                  }
                  §§push(this.harvestProgress);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr160);
                  }
               }
            }
            §§push(true);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr207);
            }
            else
            {
               §§goto(addr148);
            }
         }
         §§push(this.splitter);
         if(!_loc4_)
         {
            if(§§pop())
            {
               if(!_loc4_)
               {
                  §§goto(addr261);
               }
               §§goto(addr396);
            }
            §§goto(addr400);
         }
         §§goto(addr333);
      }
      
      private function updateResidential(param1:FieldInfoLayerResidentialVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(this.outcomeList)
            {
               if(!_loc4_)
               {
                  this.outcomeList.dataProvider = param1.imageTextValueVoArrayList;
                  if(_loc3_)
                  {
                  }
                  addr208:
                  §§push(this.harvestProgress);
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr672);
                  }
                  else
                  {
                     addr236:
                     var _loc2_:*;
                     this.harvestProgress.visible = _loc2_ = false;
                     addr238:
                     §§push(_loc2_);
                     addr231:
                     addr235:
                     addr234:
                     addr233:
                  }
                  §§pop().includeInLayout = §§pop();
                  if(_loc3_)
                  {
                     §§goto(addr242);
                  }
                  §§goto(addr672);
               }
               §§push(this.improvementIcons);
               if(!_loc4_)
               {
                  §§goto(addr315);
               }
               §§goto(addr322);
            }
            §§push(this.harvestProgress);
            if(_loc3_ || _loc3_)
            {
               if(§§pop())
               {
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  §§goto(addr616);
               }
               §§goto(addr242);
            }
            addr672:
            §§push(true);
            if(_loc3_ || _loc3_)
            {
               §§pop().activeTimer = §§pop();
               if(_loc3_)
               {
                  addr242:
                  §§push(this.improvementIcons);
                  if(_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           addr254:
                           §§push(this.improvementIcons);
                           if(_loc4_ && Boolean(param1))
                           {
                           }
                           addr315:
                           §§pop().data = param1.improvementIcons;
                           §§goto(addr684);
                        }
                        addr464:
                        §§push(param1.residentIconLib);
                        if(!_loc4_)
                        {
                           §§push(§§pop());
                           if(!_loc4_)
                           {
                              §§push(§§pop());
                              if(_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§pop();
                                       if(_loc3_ || _loc2_)
                                       {
                                          addr485:
                                          §§push(param1.residentIconName);
                                       }
                                    }
                                    §§goto(addr592);
                                 }
                                 addr495:
                                 if(§§pop())
                                 {
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§goto(addr503);
                                    }
                                    §§goto(addr519);
                                 }
                                 §§goto(addr526);
                              }
                              §§goto(addr592);
                           }
                           §§goto(addr568);
                        }
                        §§push(§§pop());
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§goto(addr495);
                        }
                        §§goto(addr592);
                     }
                     addr345:
                     §§push(this.masteryComponent);
                     if(!(_loc4_ && _loc2_))
                     {
                        if(§§pop())
                        {
                           if(_loc3_ || Boolean(this))
                           {
                              if(param1.masteryLevel >= 0)
                              {
                                 addr438:
                                 if(!(_loc4_ && Boolean(param1)))
                                 {
                                    §§push(this.masteryComponent);
                                    if(!_loc4_)
                                    {
                                       addr443:
                                       §§push(this.masteryComponent);
                                       if(!_loc4_)
                                       {
                                          §§push(true);
                                          if(_loc3_)
                                          {
                                             §§push(§§pop());
                                             if(_loc3_ || Boolean(param1))
                                             {
                                                _loc2_ = §§pop();
                                                addr446:
                                                if(!_loc4_)
                                                {
                                                   §§pop().includeInLayout = §§pop();
                                                   if(!_loc4_)
                                                   {
                                                      §§push(_loc2_);
                                                      if(!(_loc4_ && _loc3_))
                                                      {
                                                         if(!_loc4_)
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(_loc3_ || _loc3_)
                                                            {
                                                               §§push(this.masteryComponent);
                                                               if(_loc4_ && _loc2_)
                                                               {
                                                               }
                                                               §§goto(addr503);
                                                            }
                                                            §§goto(addr533);
                                                         }
                                                         addr449:
                                                         §§pop().visible = §§pop();
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         §§goto(addr503);
                                                      }
                                                      addr448:
                                                      §§goto(addr449);
                                                   }
                                                   addr447:
                                                   §§goto(addr448);
                                                   §§push(_loc2_);
                                                }
                                                §§pop().includeInLayout = §§pop();
                                                §§goto(addr447);
                                             }
                                             addr445:
                                             _loc2_ = §§pop();
                                             §§goto(addr446);
                                          }
                                          addr444:
                                          §§goto(addr445);
                                          §§push(§§pop());
                                       }
                                       §§goto(addr444);
                                       §§push(false);
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(this.masteryComponent);
                              }
                              §§goto(addr443);
                              §§push(this.masteryComponent);
                           }
                           §§goto(addr519);
                        }
                        §§push(this.residentIcon);
                        if(_loc3_ || Boolean(param1))
                        {
                           if(§§pop())
                           {
                              if(!_loc4_)
                              {
                                 §§goto(addr464);
                              }
                           }
                           §§goto(addr526);
                        }
                        §§goto(addr503);
                     }
                     §§pop().setData(param1.masteryLevel,param1.masteryProgress);
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr438);
                     }
                     §§goto(addr464);
                  }
                  §§push(this.improvementIcons);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(false);
                     if(_loc3_ || _loc3_)
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                           _loc2_ = §§pop();
                           if(_loc3_)
                           {
                              §§pop().includeInLayout = §§pop();
                              if(_loc3_)
                              {
                                 §§push(_loc2_);
                                 if(!_loc4_)
                                 {
                                    if(_loc3_)
                                    {
                                       §§pop().visible = §§pop();
                                       if(_loc3_ || Boolean(this))
                                       {
                                          addr303:
                                          §§push(param1.improvementIcons.enabled);
                                          if(_loc3_)
                                          {
                                             addr308:
                                             if(§§pop())
                                             {
                                                if(_loc4_)
                                                {
                                                }
                                                §§goto(addr616);
                                             }
                                             §§goto(addr345);
                                          }
                                          §§goto(addr495);
                                       }
                                    }
                                    §§goto(addr330);
                                 }
                                 §§goto(addr329);
                              }
                              §§goto(addr328);
                           }
                           §§goto(addr327);
                        }
                        §§goto(addr326);
                     }
                     §§goto(addr325);
                  }
                  §§goto(addr324);
               }
               §§goto(addr606);
               §§push(param1.harvestProgressVo);
            }
            addr684:
            if(!_loc4_)
            {
               addr327:
               this.improvementIcons.includeInLayout = _loc2_ = true;
               addr330:
               this.improvementIcons.visible = _loc2_;
               addr329:
               addr328:
               addr326:
               addr325:
               addr324:
               addr322:
               addr320:
               if(_loc4_ && _loc2_)
               {
               }
               addr503:
               §§push(this.residentIcon);
               if(!_loc4_)
               {
                  addr523:
                  §§push(param1.residentIconLib);
                  if(!(_loc4_ && _loc2_))
                  {
                     §§pop().dynaLibName = §§pop();
                     addr616:
                     if(_loc3_)
                     {
                        addr519:
                        §§push(this.residentIcon);
                     }
                     §§push(this.splitter);
                     if(_loc3_)
                     {
                        addr620:
                        §§push(this.splitter);
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(true);
                           if(!_loc4_)
                           {
                              addr680:
                              §§push(§§pop());
                              if(_loc3_)
                              {
                                 _loc2_ = §§pop();
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§pop().visible = §§pop();
                                    if(!_loc4_)
                                    {
                                       §§push(_loc2_);
                                       if(_loc3_ || Boolean(this))
                                       {
                                          if(_loc3_)
                                          {
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc3_ || Boolean(this))
                                             {
                                             }
                                          }
                                       }
                                       addr683:
                                       §§pop().includeInLayout = §§pop();
                                    }
                                    addr682:
                                    §§goto(addr683);
                                 }
                                 addr681:
                                 §§goto(addr682);
                                 §§push(_loc2_);
                              }
                              §§pop().visible = §§pop();
                              §§goto(addr681);
                           }
                           addr679:
                           _loc2_ = §§pop();
                           §§goto(addr680);
                        }
                        addr678:
                        §§goto(addr679);
                        §§push(§§pop());
                     }
                     else
                     {
                        addr675:
                        §§push(this.splitter);
                     }
                     §§goto(addr678);
                     §§push(false);
                  }
                  §§pop().dynaBmpSourceName = §§pop();
                  if(!_loc4_)
                  {
                     addr526:
                     §§push(this.splitter);
                     if(_loc3_)
                     {
                        if(§§pop())
                        {
                           if(!_loc4_)
                           {
                              addr533:
                              §§push(param1.harvestProgressVo);
                              if(_loc3_ || _loc2_)
                              {
                                 §§push(§§pop().waitingForStart);
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    addr550:
                                    §§push(!§§pop());
                                    if(!_loc4_)
                                    {
                                       §§push(§§pop());
                                       if(_loc3_)
                                       {
                                       }
                                       addr568:
                                       §§pop();
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    addr592:
                                    addr593:
                                    if(§§pop())
                                    {
                                       if(!_loc4_)
                                       {
                                          addr596:
                                          §§pop();
                                          if(_loc4_ && _loc2_)
                                          {
                                          }
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc4_ && _loc3_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§push(this.splitter);
                                    }
                                    §§goto(addr675);
                                 }
                                 addr557:
                                 §§push(§§pop());
                                 if(!_loc4_)
                                 {
                                    addr560:
                                    if(§§pop())
                                    {
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§goto(addr568);
                                       }
                                    }
                                    §§goto(addr592);
                                 }
                                 §§goto(addr593);
                              }
                              addr580:
                              §§push(§§pop().targetTime);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                 }
                              }
                              §§goto(addr592);
                              §§push(§§pop());
                           }
                           §§push(param1.harvestProgressVo);
                           if(_loc3_ || _loc3_)
                           {
                              §§goto(addr580);
                           }
                           addr606:
                           §§goto(addr580);
                           §§push(§§pop().cycleLength);
                        }
                     }
                     §§goto(addr620);
                  }
                  §§goto(addr616);
               }
               §§goto(addr523);
               §§push(param1.residentIconName);
            }
            return;
         }
         §§push(this.harvestProgress);
         if(_loc3_)
         {
            §§pop().data = param1.harvestProgressVo;
            if(!(_loc4_ && _loc2_))
            {
               §§push(param1.harvestProgressVo);
               if(!_loc4_)
               {
                  §§push(§§pop().waitingForStart);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(!§§pop());
                     if(!_loc4_)
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc3_ || _loc2_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc4_)
                                 {
                                    §§pop();
                                    if(!(_loc4_ && _loc2_))
                                    {
                                       §§push(param1.harvestProgressVo);
                                       if(_loc3_)
                                       {
                                          §§push(§§pop().targetTime);
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             §§push(§§pop());
                                             if(_loc3_ || Boolean(param1))
                                             {
                                             }
                                             addr128:
                                             §§pop();
                                             if(_loc3_)
                                             {
                                                §§push(param1.harvestProgressVo);
                                                if(_loc3_)
                                                {
                                                   §§push(§§pop().cycleLength);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   §§goto(addr533);
                                                }
                                             }
                                             §§goto(addr320);
                                          }
                                          §§push(§§pop());
                                          if(_loc3_ || Boolean(param1))
                                          {
                                             addr146:
                                             if(§§pop())
                                             {
                                                if(_loc3_ || Boolean(param1))
                                                {
                                                   §§push(this.harvestProgress);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(this.harvestProgress);
                                             }
                                             §§goto(addr231);
                                          }
                                          §§goto(addr596);
                                       }
                                    }
                                    §§goto(addr485);
                                 }
                                 §§goto(addr308);
                              }
                              §§push(§§pop());
                              if(_loc3_)
                              {
                              }
                              §§goto(addr560);
                           }
                           if(§§pop())
                           {
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§goto(addr128);
                              }
                              §§goto(addr550);
                           }
                           §§goto(addr146);
                        }
                        §§goto(addr568);
                     }
                     §§goto(addr550);
                  }
                  §§goto(addr557);
               }
               §§goto(addr533);
            }
            §§goto(addr303);
         }
         §§push(this.harvestProgress);
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(true);
            if(_loc3_)
            {
               §§push(§§pop());
               if(_loc3_ || Boolean(param1))
               {
                  _loc2_ = §§pop();
                  if(!_loc4_)
                  {
                     §§pop().visible = §§pop();
                     if(_loc3_)
                     {
                        §§push(_loc2_);
                        if(!(_loc4_ && _loc2_))
                        {
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§pop().includeInLayout = §§pop();
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr208);
                              }
                              §§goto(addr254);
                           }
                           §§goto(addr208);
                        }
                     }
                     §§goto(addr238);
                  }
                  §§goto(addr236);
               }
               §§goto(addr235);
            }
            §§goto(addr234);
         }
         §§goto(addr233);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.updateDisplayList(param1,param2);
            if(_loc4_ || Boolean(this))
            {
            }
            §§goto(addr71);
         }
         this.x = this._position.x - this.width / 2;
         if(!(_loc3_ && Boolean(this)))
         {
            this.y = this._position.y - this.height;
         }
         addr71:
      }
      
      override protected function measure() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.measure();
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc3_:FieldInfoLayerResidentialVo = null;
         var _loc4_:FieldInfoLayerDecorationVo = null;
         var _loc5_:FieldInfoLayerPowerPlantVo = null;
         var _loc6_:FieldInfoLayerProductionVo = null;
         var _loc7_:FieldInfoLayerShopVo = null;
         var _loc8_:FieldInfoLayerConstructionVo = null;
         var _loc9_:FieldInfoLayerTownHallVo = null;
         var _loc10_:FieldInfoLayerEmergencyVo = null;
         var _loc11_:FieldInfoLayerSecurityGradeVo = null;
         var _loc12_:FieldInfoLayerInfrastructureDecorationVo = null;
         var _loc13_:FieldInfoLayerInfrastructureBuildingVo = null;
         if(!(_loc15_ && Boolean(param1)))
         {
            super.partAdded(param1,param2);
            if(_loc14_)
            {
               if(param2 == this.headerComponent)
               {
                  if(!_loc15_)
                  {
                     §§push(this._data);
                     if(!(_loc15_ && Boolean(param1)))
                     {
                        if(§§pop())
                        {
                           if(_loc14_ || Boolean(_loc3_))
                           {
                              this.headerComponent.data = this._data;
                              if(_loc15_ && Boolean(param1))
                              {
                                 addr732:
                                 §§push(this._data);
                                 if(!(_loc15_ && Boolean(_loc3_)))
                                 {
                                    addr741:
                                    _loc8_ = §§pop() as FieldInfoLayerConstructionVo;
                                    if(!_loc15_)
                                    {
                                       this.infoLabel.text = _loc8_.stepLabel;
                                    }
                                 }
                                 else
                                 {
                                    addr778:
                                    _loc9_ = §§pop() as FieldInfoLayerTownHallVo;
                                    §§push(_loc9_.levelText);
                                    if(_loc14_ || Boolean(this))
                                    {
                                       §§push(§§pop() == null);
                                       if(!(_loc15_ && Boolean(param2)))
                                       {
                                          §§push(!§§pop());
                                          if(!(_loc15_ && Boolean(this)))
                                          {
                                             §§push(§§pop());
                                             if(!_loc15_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc15_ && Boolean(param1)))
                                                   {
                                                      §§pop();
                                                      if(_loc14_ || Boolean(_loc3_))
                                                      {
                                                         §§push(_loc9_.levelText);
                                                         if(_loc14_ || Boolean(_loc3_))
                                                         {
                                                         }
                                                         addr869:
                                                         addr870:
                                                         §§push(§§pop() == " ");
                                                         if(_loc15_)
                                                         {
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(_loc14_ || Boolean(param1))
                                                            {
                                                               this.infoLabel.text = _loc9_.levelText;
                                                            }
                                                         }
                                                      }
                                                      addr887:
                                                   }
                                                }
                                                addr850:
                                                §§push(§§pop());
                                             }
                                             if(§§pop())
                                             {
                                                if(!(_loc15_ && Boolean(param1)))
                                                {
                                                   §§pop();
                                                   if(!(_loc15_ && Boolean(_loc3_)))
                                                   {
                                                      §§goto(addr869);
                                                      §§push(_loc9_.levelText);
                                                   }
                                                   §§goto(addr887);
                                                }
                                             }
                                             §§goto(addr869);
                                          }
                                       }
                                       addr873:
                                       §§goto(addr869);
                                       §§push(!§§pop());
                                    }
                                    §§push("");
                                    if(_loc14_)
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(_loc14_)
                                       {
                                          §§push(!§§pop());
                                          if(_loc14_ || Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr873);
                                       }
                                       §§goto(addr850);
                                    }
                                    §§goto(addr870);
                                 }
                                 addr966:
                              }
                           }
                           else
                           {
                              addr206:
                              §§push(this._data);
                              if(!(_loc15_ && Boolean(param1)))
                              {
                                 _loc8_ = §§pop() as FieldInfoLayerConstructionVo;
                                 if(!(_loc15_ && Boolean(param2)))
                                 {
                                    this.harvestProgress.data = _loc8_.harvestProgressVo;
                                 }
                                 addr291:
                              }
                              else
                              {
                                 addr1344:
                                 if(§§pop() is FieldInfoLayerInfrastructureBuildingVo)
                                 {
                                    addr1347:
                                    §§push(this._data);
                                 }
                              }
                           }
                        }
                     }
                     else
                     {
                        addr1257:
                        _loc11_ = §§pop() as FieldInfoLayerSecurityGradeVo;
                        if(_loc14_ || Boolean(this))
                        {
                           this.securityStatus.data = _loc11_.securityGrades;
                        }
                     }
                  }
                  else
                  {
                     addr1306:
                     §§push(this._data);
                     if(!_loc15_)
                     {
                        addr1310:
                        _loc12_ = §§pop() as FieldInfoLayerInfrastructureDecorationVo;
                        if(_loc14_)
                        {
                           this.departmentList.dataProvider = _loc12_.departmentList;
                        }
                        addr1321:
                     }
                  }
                  addr1349:
                  _loc13_ = §§pop() as FieldInfoLayerInfrastructureBuildingVo;
                  if(_loc14_ || Boolean(_loc3_))
                  {
                     this.departmentProfessionalsComponent.data = _loc13_.departmentProfessionalData;
                  }
               }
               else if(param2 == this.harvestProgress)
               {
                  if(_loc14_ || Boolean(this))
                  {
                     §§push(this._data);
                     if(_loc14_ || Boolean(this))
                     {
                        §§push(§§pop() is FieldInfoLayerResidentialVo);
                        if(_loc14_)
                        {
                           if(§§pop())
                           {
                              if(_loc14_)
                              {
                                 §§push(this._data);
                                 if(_loc14_ || Boolean(param1))
                                 {
                                    _loc3_ = §§pop() as FieldInfoLayerResidentialVo;
                                    if(_loc14_ || Boolean(param1))
                                    {
                                       this.harvestProgress.data = _loc3_.harvestProgressVo;
                                    }
                                 }
                                 else
                                 {
                                    addr247:
                                    _loc10_ = §§pop() as FieldInfoLayerEmergencyVo;
                                    if(_loc10_.emergencyStatus == EmergencyConstants.EMERGENCY_STATUS_STARTED)
                                    {
                                       if(!_loc15_)
                                       {
                                          §§push(this.harvestProgress);
                                          if(!(_loc15_ && Boolean(param2)))
                                          {
                                             addr290:
                                             §§push(true);
                                             if(!(_loc15_ && Boolean(param1)))
                                             {
                                                §§pop().revertFlow = §§pop();
                                                if(_loc14_)
                                                {
                                                   §§push(this.harvestProgress);
                                                   if(!_loc15_)
                                                   {
                                                      §§pop().data = _loc10_.timerVo;
                                                      if(_loc15_)
                                                      {
                                                      }
                                                   }
                                                }
                                                §§push(this.harvestProgress);
                                             }
                                             §§pop().activeTimer = §§pop();
                                          }
                                          §§goto(addr290);
                                          §§push(true);
                                       }
                                    }
                                 }
                                 §§goto(addr291);
                              }
                              else
                              {
                                 addr609:
                                 §§push(this._data);
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    _loc12_ = §§pop() as FieldInfoLayerInfrastructureDecorationVo;
                                    if(_loc14_ || Boolean(param1))
                                    {
                                       this.modifierValueComponent.data = _loc12_.modifierValueVo;
                                    }
                                    addr634:
                                 }
                                 else
                                 {
                                    addr1289:
                                    §§push(§§pop() is FieldInfoLayerInfrastructureDecorationVo);
                                    if(_loc14_ || Boolean(param2))
                                    {
                                       addr1298:
                                       if(§§pop())
                                       {
                                          if(_loc14_ || Boolean(param2))
                                          {
                                             §§goto(addr1306);
                                          }
                                          else
                                          {
                                             addr1328:
                                             §§push(this._data);
                                             if(_loc14_ || Boolean(_loc3_))
                                             {
                                                §§goto(addr1344);
                                             }
                                          }
                                          §§goto(addr1349);
                                       }
                                       §§goto(addr1321);
                                    }
                                    §§goto(addr1344);
                                 }
                              }
                           }
                           else
                           {
                              §§push(this._data);
                              if(_loc14_)
                              {
                                 §§push(§§pop() is FieldInfoLayerProductionVo);
                                 if(!_loc15_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc15_)
                                       {
                                          §§push(this._data);
                                          if(!_loc15_)
                                          {
                                             _loc6_ = §§pop() as FieldInfoLayerProductionVo;
                                             if(_loc14_ || Boolean(this))
                                             {
                                                this.harvestProgress.data = _loc6_.harvestProgressVo;
                                             }
                                             §§goto(addr291);
                                          }
                                          else
                                          {
                                             addr544:
                                             _loc5_ = §§pop() as FieldInfoLayerPowerPlantVo;
                                             if(_loc14_ || Boolean(_loc3_))
                                             {
                                                this.modifierValueComponent.data = _loc5_.modifierValueVo;
                                             }
                                             §§goto(addr634);
                                          }
                                       }
                                       else
                                       {
                                          addr1248:
                                          §§push(this._data);
                                          if(!(_loc15_ && Boolean(this)))
                                          {
                                             §§goto(addr1257);
                                          }
                                          else
                                          {
                                             §§goto(addr1310);
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(this._data);
                                       if(_loc14_ || Boolean(this))
                                       {
                                          §§push(§§pop() is FieldInfoLayerConstructionVo);
                                          if(!(_loc15_ && Boolean(this)))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc14_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr206);
                                                }
                                                else
                                                {
                                                   addr1213:
                                                   §§push(this._data);
                                                   if(!_loc15_)
                                                   {
                                                      addr1217:
                                                      _loc10_ = §§pop() as FieldInfoLayerEmergencyVo;
                                                      if(_loc10_.securityData)
                                                      {
                                                         if(!_loc15_)
                                                         {
                                                            this.securityStatus.data = _loc10_.securityData;
                                                         }
                                                      }
                                                      §§goto(addr1257);
                                                   }
                                                }
                                                §§goto(addr1349);
                                             }
                                             else
                                             {
                                                §§push(this._data);
                                                if(_loc14_)
                                                {
                                                   §§push(§§pop() is FieldInfoLayerEmergencyVo);
                                                   if(!_loc15_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!_loc15_)
                                                         {
                                                            §§push(this._data);
                                                            if(_loc15_)
                                                            {
                                                               addr998:
                                                               _loc8_ = §§pop() as FieldInfoLayerConstructionVo;
                                                               if(_loc14_ || Boolean(param1))
                                                               {
                                                                  this.buildCostsComponent.data = _loc8_.miniLayerVo;
                                                               }
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr904:
                                                            §§push(this._data);
                                                            if(_loc14_ || Boolean(this))
                                                            {
                                                               _loc10_ = §§pop() as FieldInfoLayerEmergencyVo;
                                                               if(_loc14_)
                                                               {
                                                                  this.infoLabel.text = _loc10_.infoText;
                                                               }
                                                               §§goto(addr966);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr1289);
                                                            }
                                                         }
                                                      }
                                                   }
                                                }
                                                §§goto(addr247);
                                             }
                                          }
                                          §§goto(addr1344);
                                       }
                                       else
                                       {
                                          addr387:
                                          §§push(§§pop() is FieldInfoLayerResidentialVo);
                                          if(!(_loc15_ && Boolean(this)))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc14_)
                                                {
                                                   addr399:
                                                   §§push(this._data);
                                                   if(_loc15_ && Boolean(param2))
                                                   {
                                                      addr570:
                                                      §§push(§§pop() is FieldInfoLayerShopVo);
                                                      if(_loc14_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!_loc15_)
                                                            {
                                                               §§push(this._data);
                                                               if(!_loc15_)
                                                               {
                                                                  _loc7_ = §§pop() as FieldInfoLayerShopVo;
                                                                  if(_loc14_)
                                                                  {
                                                                     this.modifierValueComponent.data = _loc7_.modifierValueVo;
                                                                  }
                                                                  §§goto(addr634);
                                                               }
                                                               else
                                                               {
                                                                  addr1206:
                                                                  §§push(§§pop() is FieldInfoLayerEmergencyVo);
                                                                  if(_loc14_)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(!_loc15_)
                                                                        {
                                                                           §§goto(addr1213);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr1328);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(this._data);
                                                                        if(!_loc15_)
                                                                        {
                                                                           §§push(§§pop() is FieldInfoLayerSecurityGradeVo);
                                                                           if(_loc14_)
                                                                           {
                                                                           }
                                                                        }
                                                                        §§goto(addr1344);
                                                                     }
                                                                  }
                                                                  addr1240:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc15_ && Boolean(_loc3_))
                                                                     {
                                                                        §§goto(addr1306);
                                                                     }
                                                                     §§goto(addr1310);
                                                                  }
                                                                  §§goto(addr1257);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr946:
                                                               §§push(this._data);
                                                               if(!_loc15_)
                                                               {
                                                                  _loc11_ = §§pop() as FieldInfoLayerSecurityGradeVo;
                                                                  if(_loc14_ || Boolean(this))
                                                                  {
                                                                     this.infoLabel.text = _loc11_.infoText;
                                                                  }
                                                                  §§goto(addr966);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr998);
                                                               }
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(this._data);
                                                            if(!_loc15_)
                                                            {
                                                               §§push(§§pop() is FieldInfoLayerInfrastructureDecorationVo);
                                                               if(_loc14_ || Boolean(_loc3_))
                                                               {
                                                                  addr606:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc14_)
                                                                     {
                                                                        §§goto(addr609);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr904);
                                                                     }
                                                                  }
                                                                  §§goto(addr634);
                                                               }
                                                               else
                                                               {
                                                                  addr724:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc14_ || Boolean(this))
                                                                     {
                                                                        §§goto(addr732);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr1347);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(this._data);
                                                                     if(!_loc15_)
                                                                     {
                                                                        addr757:
                                                                        §§push(§§pop() is FieldInfoLayerTownHallVo);
                                                                        if(_loc14_ || Boolean(this))
                                                                        {
                                                                           addr766:
                                                                           if(§§pop())
                                                                           {
                                                                              if(!(_loc15_ && Boolean(_loc3_)))
                                                                              {
                                                                                 addr774:
                                                                                 §§push(this._data);
                                                                                 if(_loc14_)
                                                                                 {
                                                                                    §§goto(addr778);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§goto(addr1217);
                                                                                 }
                                                                              }
                                                                              §§goto(addr1257);
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(this._data);
                                                                              if(!_loc15_)
                                                                              {
                                                                                 §§push(§§pop() is FieldInfoLayerEmergencyVo);
                                                                                 if(_loc14_ || Boolean(_loc3_))
                                                                                 {
                                                                                 }
                                                                                 addr986:
                                                                                 if(§§pop())
                                                                                 {
                                                                                    if(_loc14_ || Boolean(this))
                                                                                    {
                                                                                       addr994:
                                                                                       §§push(this._data);
                                                                                       if(!_loc15_)
                                                                                       {
                                                                                          §§goto(addr998);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          addr1065:
                                                                                          §§push(§§pop() is FieldInfoLayerTownHallVo);
                                                                                          if(_loc15_ && Boolean(param1))
                                                                                          {
                                                                                             §§goto(addr1240);
                                                                                          }
                                                                                          §§goto(addr1257);
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§goto(addr1328);
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(this._data);
                                                                                    if(_loc15_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr1349);
                                                            }
                                                            addr934:
                                                            §§push(§§pop() is FieldInfoLayerSecurityGradeVo);
                                                            if(_loc15_ && Boolean(param1))
                                                            {
                                                               §§goto(addr1298);
                                                            }
                                                         }
                                                         §§goto(addr1310);
                                                      }
                                                      addr1074:
                                                      if(§§pop())
                                                      {
                                                         if(!(_loc15_ && Boolean(_loc3_)))
                                                         {
                                                            addr1082:
                                                            §§push(this._data);
                                                            if(_loc14_)
                                                            {
                                                               _loc9_ = §§pop() as FieldInfoLayerTownHallVo;
                                                               §§push(_loc9_.flavourText);
                                                               if(!(_loc15_ && Boolean(_loc3_)))
                                                               {
                                                                  §§push(§§pop() == null);
                                                                  if(_loc14_ || Boolean(_loc3_))
                                                                  {
                                                                     §§push(!§§pop());
                                                                     if(_loc15_)
                                                                     {
                                                                     }
                                                                     addr1177:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc14_ || Boolean(param2))
                                                                        {
                                                                           addr1185:
                                                                           this.flavourText.text = _loc9_.flavourText;
                                                                        }
                                                                     }
                                                                  }
                                                                  §§push(§§pop());
                                                                  if(_loc14_ || Boolean(this))
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        addr1162:
                                                                        if(!(_loc15_ && Boolean(this)))
                                                                        {
                                                                           §§pop();
                                                                           if(!_loc15_)
                                                                           {
                                                                              §§push(_loc9_.flavourText);
                                                                              if(!_loc15_)
                                                                              {
                                                                                 §§push("");
                                                                                 if(!(_loc15_ && Boolean(this)))
                                                                                 {
                                                                                    §§push(§§pop() == §§pop());
                                                                                    if(!_loc15_)
                                                                                    {
                                                                                       §§push(!§§pop());
                                                                                       if(_loc15_ && Boolean(param1))
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 addr1173:
                                                                                 §§push(§§pop() == §§pop());
                                                                                 if(!_loc15_)
                                                                                 {
                                                                                    §§push(!§§pop());
                                                                                 }
                                                                                 §§goto(addr1177);
                                                                              }
                                                                           }
                                                                           addr1170:
                                                                           §§push(_loc9_.flavourText);
                                                                        }
                                                                        §§pop();
                                                                        if(!(_loc15_ && Boolean(this)))
                                                                        {
                                                                           §§goto(addr1170);
                                                                        }
                                                                        §§goto(addr1185);
                                                                     }
                                                                     §§push(§§pop());
                                                                  }
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc14_ || Boolean(this))
                                                                     {
                                                                        §§goto(addr1162);
                                                                     }
                                                                  }
                                                                  §§goto(addr1177);
                                                               }
                                                               §§goto(addr1173);
                                                               §§push(" ");
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr1257);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr1347);
                                                         }
                                                      }
                                                   }
                                                }
                                                §§goto(addr1248);
                                             }
                                             addr465:
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(!_loc15_)
                                          {
                                             §§goto(addr946);
                                          }
                                          else
                                          {
                                             addr978:
                                             §§push(this._data);
                                             if(_loc14_)
                                             {
                                                §§push(§§pop() is FieldInfoLayerConstructionVo);
                                                if(!_loc15_)
                                                {
                                                   §§goto(addr986);
                                                }
                                                addr1023:
                                                if(§§pop())
                                                {
                                                   if(_loc15_)
                                                   {
                                                      addr1202:
                                                      §§push(this._data);
                                                      if(_loc14_)
                                                      {
                                                         §§goto(addr1206);
                                                      }
                                                   }
                                                   §§goto(addr1257);
                                                }
                                                §§goto(addr998);
                                             }
                                             §§goto(addr1217);
                                          }
                                       }
                                       §§goto(addr732);
                                    }
                                 }
                                 else
                                 {
                                    addr490:
                                    if(§§pop())
                                    {
                                       if(_loc14_)
                                       {
                                          addr493:
                                          §§push(this._data);
                                          if(_loc15_ && Boolean(this))
                                          {
                                             §§goto(addr757);
                                          }
                                       }
                                       §§goto(addr994);
                                    }
                                    else
                                    {
                                       §§push(this._data);
                                       if(_loc14_)
                                       {
                                          §§push(§§pop() is FieldInfoLayerPowerPlantVo);
                                          if(!_loc15_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc14_ || Boolean(param2))
                                                {
                                                   addr535:
                                                   §§push(this._data);
                                                   if(_loc14_ || Boolean(_loc3_))
                                                   {
                                                      §§goto(addr544);
                                                   }
                                                   else
                                                   {
                                                      addr650:
                                                      §§push(§§pop() is FieldInfoLayerShopVo);
                                                      if(!(_loc15_ && Boolean(_loc3_)))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!_loc15_)
                                                            {
                                                               §§push(this._data);
                                                               if(_loc14_ || Boolean(param2))
                                                               {
                                                                  _loc7_ = §§pop() as FieldInfoLayerShopVo;
                                                                  if(_loc14_ || Boolean(this))
                                                                  {
                                                                     this.needsList.dataProvider = _loc7_.residentialNeedVoList;
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr741);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr994);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr1074);
                                                   }
                                                }
                                                §§goto(addr1347);
                                             }
                                             else
                                             {
                                                §§push(this._data);
                                                if(!(_loc15_ && Boolean(this)))
                                                {
                                                   §§goto(addr570);
                                                }
                                             }
                                             §§goto(addr1310);
                                          }
                                          §§goto(addr606);
                                       }
                                    }
                                 }
                                 §§goto(addr1344);
                              }
                              _loc3_ = §§pop() as FieldInfoLayerResidentialVo;
                              if(!(_loc15_ && Boolean(param1)))
                              {
                                 §§push(_loc3_.residentIconLib);
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    addr441:
                                    §§push(§§pop());
                                    if(!_loc15_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc14_)
                                          {
                                             §§pop();
                                             if(!_loc15_)
                                             {
                                                §§push(_loc3_.residentIconName);
                                             }
                                          }
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc14_)
                                       {
                                       }
                                    }
                                    §§goto(addr465);
                                 }
                                 §§goto(addr441);
                                 §§push(§§pop());
                              }
                              §§push(this.residentIcon);
                              if(!(_loc15_ && Boolean(param1)))
                              {
                                 §§push(_loc3_.residentIconLib);
                                 if(!_loc15_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(_loc14_)
                                    {
                                       §§push(this.residentIcon);
                                    }
                                    §§goto(addr465);
                                 }
                                 addr464:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 §§goto(addr465);
                              }
                              §§goto(addr464);
                              §§push(_loc3_.residentIconName);
                           }
                        }
                        addr901:
                        if(§§pop())
                        {
                           if(_loc14_)
                           {
                              §§goto(addr904);
                           }
                           else
                           {
                              §§goto(addr1248);
                           }
                        }
                        else
                        {
                           §§push(this._data);
                           if(!(_loc15_ && Boolean(param2)))
                           {
                              §§goto(addr934);
                           }
                        }
                     }
                     _loc4_ = §§pop() as FieldInfoLayerDecorationVo;
                     if(!(_loc15_ && Boolean(this)))
                     {
                        this.modifierValueComponent.data = _loc4_.modifierValueVo;
                     }
                     §§goto(addr634);
                  }
                  else
                  {
                     addr706:
                     §§push(this._data);
                     if(!(_loc15_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop() is FieldInfoLayerConstructionVo);
                        if(_loc14_ || Boolean(this))
                        {
                           §§goto(addr724);
                        }
                        §§goto(addr901);
                     }
                  }
                  §§push(§§pop() is FieldInfoLayerEmergencyVo);
                  if(!_loc15_)
                  {
                     §§goto(addr1023);
                  }
                  else
                  {
                     §§goto(addr570);
                  }
               }
               else if(param2 == this.outcomeList)
               {
                  if(!_loc15_)
                  {
                     §§push(this._data);
                     if(!(_loc15_ && Boolean(param1)))
                     {
                        §§push(§§pop() is FieldInfoLayerResidentialVo);
                        if(_loc14_)
                        {
                           if(§§pop())
                           {
                              if(_loc14_)
                              {
                                 §§push(this._data);
                                 if(_loc14_)
                                 {
                                    _loc3_ = §§pop() as FieldInfoLayerResidentialVo;
                                    if(_loc14_ || Boolean(this))
                                    {
                                       this.outcomeList.dataProvider = _loc3_.imageTextValueVoArrayList;
                                    }
                                    addr371:
                                 }
                                 else
                                 {
                                    §§goto(addr778);
                                 }
                              }
                              else
                              {
                                 §§goto(addr535);
                              }
                           }
                           else
                           {
                              §§push(this._data);
                              if(!_loc15_)
                              {
                                 §§push(§§pop() is FieldInfoLayerProductionVo);
                                 if(!_loc15_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc14_ || Boolean(param2))
                                       {
                                          §§push(this._data);
                                          if(_loc14_)
                                          {
                                             _loc6_ = §§pop() as FieldInfoLayerProductionVo;
                                             if(!(_loc15_ && Boolean(_loc3_)))
                                             {
                                                this.outcomeList.dataProvider = _loc6_.imageTextValueVoArrayList;
                                             }
                                          }
                                       }
                                       §§goto(addr609);
                                    }
                                    §§goto(addr371);
                                 }
                              }
                           }
                           §§goto(addr1344);
                        }
                        §§goto(addr766);
                     }
                     §§goto(addr544);
                  }
                  else
                  {
                     §§goto(addr399);
                  }
               }
               else if(param2 == this.residentIcon)
               {
                  if(_loc14_ || Boolean(this))
                  {
                     §§push(this._data);
                     if(!_loc15_)
                     {
                        §§goto(addr387);
                     }
                     §§goto(addr1310);
                  }
                  else
                  {
                     §§goto(addr493);
                  }
               }
               else if(param2 == this.modifierValueComponent)
               {
                  if(_loc14_ || Boolean(this))
                  {
                     §§push(this._data);
                     if(_loc14_ || Boolean(this))
                     {
                        §§push(§§pop() is FieldInfoLayerDecorationVo);
                        if(_loc14_)
                        {
                           §§goto(addr490);
                        }
                        §§goto(addr606);
                     }
                     §§goto(addr1310);
                  }
                  §§goto(addr1248);
               }
               else if(param2 == this.needsList)
               {
                  if(!_loc15_)
                  {
                     §§push(this._data);
                     if(!(_loc15_ && Boolean(param2)))
                     {
                        §§goto(addr650);
                     }
                  }
                  else
                  {
                     §§goto(addr774);
                  }
                  §§goto(addr1217);
               }
               else if(param2 == this.infoLabel)
               {
                  if(_loc14_ || Boolean(param2))
                  {
                     §§goto(addr706);
                  }
               }
               else if(param2 == this.buildCostsComponent)
               {
                  if(!(_loc15_ && Boolean(this)))
                  {
                     §§goto(addr978);
                  }
                  §§goto(addr1213);
               }
               else if(param2 == this.flavourText)
               {
                  if(_loc14_)
                  {
                  }
                  §§goto(addr1082);
               }
               else if(param2 == this.securityStatus)
               {
                  if(_loc14_ || Boolean(param2))
                  {
                     §§goto(addr1202);
                  }
                  else
                  {
                     addr1285:
                     §§push(this._data);
                     if(_loc14_)
                     {
                        §§goto(addr1289);
                     }
                  }
                  §§goto(addr1344);
               }
               else if(param2 == this.departmentList)
               {
                  if(!(_loc15_ && Boolean(param1)))
                  {
                     §§goto(addr1285);
                  }
                  §§goto(addr1306);
               }
               else if(param2 == this.departmentProfessionalsComponent)
               {
                  if(_loc14_)
                  {
                     §§goto(addr1328);
                  }
                  §§goto(addr1347);
               }
               §§goto(addr1365);
            }
            §§push(this._data);
            if(!_loc15_)
            {
               §§goto(addr1065);
            }
            else
            {
               §§goto(addr1206);
            }
         }
         §§push(this._data);
         if(!(_loc15_ && Boolean(param2)))
         {
            _loc10_ = §§pop() as FieldInfoLayerEmergencyVo;
            if(_loc10_.damageData)
            {
               if(_loc14_ || Boolean(param1))
               {
                  this.buildCostsComponent.data = _loc10_.damageData;
               }
            }
            §§goto(addr998);
         }
         else
         {
            §§goto(addr1217);
         }
      }
   }
}

