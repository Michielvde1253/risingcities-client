package net.bigpoint.cityrama.view.schoolBook.ui.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.model.departmentBook.vo.DepartmentThresholdBarVo;
   import net.bigpoint.cityrama.model.schoolBook.vo.SchoolBookDepartmentVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalAttributeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.HeaderComponentSmall;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.SecurityBarPartComponent;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.cityrama.view.schoolBook.ui.events.SchoolBookEvent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Button;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class SchoolBookEducationFinishedContentRight extends Group
   {
      private var _1474880769assignButton:MultistateButton;
      
      private var _2075077202barContainer:Group;
      
      private var _319890477buildingContainer:Group;
      
      private var _400476409buildingImage:BriskImageDynaLib;
      
      private var _1352707381buildingStatusImage:BriskImageDynaLib;
      
      private var _453556521departmentImage:BriskImageDynaLib;
      
      private var _1112078072fireButton:MultistateButton;
      
      private var _1846981337informationHeader:HeaderComponentSmall;
      
      private var _1724029514partComponent:SecurityBarPartComponent;
      
      private var _75450170scrollLeftButton:DynamicImageButton;
      
      private var _1993162593scrollRightButton:DynamicImageButton;
      
      private var _1423635287toMarketButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:SchoolBookDepartmentVo;
      
      private var _infrastructureBuildings:Vector.<InfrastructureBuildingFieldObject>;
      
      private var _departmentThresholdBarVo:Vector.<DepartmentThresholdBarVo>;
      
      private var _dataIsDirty:Boolean;
      
      private var _index:int = 0;
      
      private var _studentData:ProfessionalDTO;
      
      private var _totalPerceptionPointsInBuilding:int;
      
      private var _rangeCurrent:Number;
      
      private var _rangePossible:Number;
      
      public function SchoolBookEducationFinishedContentRight()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         mx_internal::_document = this;
         if(!(_loc1_ && _loc1_))
         {
            this.mxmlContent = [this._SchoolBookEducationFinishedContentRight_Group2_c()];
         }
         addr46:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               §§goto(addr43);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function hireProfessional() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            dispatchEvent(new SchoolBookEvent(SchoolBookEvent.HIRE_PROFESSIONAL_TO_DEPARTMENT,true));
         }
      }
      
      public function set data(param1:SchoolBookDepartmentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(param1 == null);
            if(_loc3_ || _loc2_)
            {
               §§push(!§§pop());
               if(_loc3_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc2_)
                     {
                        §§pop();
                        if(_loc3_)
                        {
                           §§push(RandomUtilities.isEqual(param1,this._data));
                           if(_loc3_ || Boolean(param1))
                           {
                           }
                        }
                        §§goto(addr151);
                     }
                  }
               }
               §§push(!§§pop());
            }
            if(§§pop())
            {
               if(_loc3_ || _loc2_)
               {
                  this._data = param1;
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     §§push(this._data);
                     if(_loc3_)
                     {
                        if(§§pop().infrastructureBuildings)
                        {
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                        addr109:
                        §§push(this._data);
                     }
                     if(§§pop().departmentThresholdBarVo)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           this._departmentThresholdBarVo = this._data.departmentThresholdBarVo;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                     }
                     addr139:
                     this._dataIsDirty = true;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               invalidateProperties();
            }
            addr151:
            return;
         }
         this._infrastructureBuildings = this._data.infrastructureBuildings;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr109);
         }
         §§goto(addr139);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.commitProperties();
            if(!_loc1_)
            {
               §§push(this._dataIsDirty);
               if(!(_loc1_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                     addr66:
                     addr77:
                     §§push(this._infrastructureBuildings.length);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(§§pop());
                        if(!_loc1_)
                        {
                           if(§§pop())
                           {
                              if(!_loc1_)
                              {
                                 §§pop();
                                 if(!(_loc1_ && Boolean(this)))
                                 {
                                    addr100:
                                    §§push(this._infrastructureBuildings[this._index]);
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                 }
                                 addr133:
                                 §§push(Boolean(this._studentData));
                              }
                           }
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc1_ && _loc2_)
                           {
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           addr139:
                           this.showIndexData();
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr154);
               }
               §§pop();
               if(!_loc1_)
               {
                  §§goto(addr133);
               }
               §§goto(addr139);
            }
            this.assignTexts();
            if(!_loc1_)
            {
               this.assignTooltips();
            }
            §§goto(addr154);
         }
         this._dataIsDirty = false;
         if(!(_loc1_ && Boolean(this)))
         {
            this.buildingImage.dynaLibName = "gui_popups_architect_17001_17005";
            if(_loc2_)
            {
            }
            §§goto(addr100);
         }
         §§push(this._infrastructureBuildings);
         if(this._infrastructureBuildings)
         {
            §§pop();
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr66);
            }
            addr154:
            return;
         }
         §§goto(addr77);
      }
      
      private function showIndexData() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.buildingImage);
            §§push("FieldItem_");
            if(!_loc1_)
            {
               §§push(§§pop() + this._infrastructureBuildings[this._index].billboardObjectVo.configPlayfieldItemVo.gfxId);
               if(_loc1_)
               {
               }
               §§goto(addr34);
            }
            addr34:
            §§pop().dynaBmpSourceName = §§pop();
            if(!_loc1_)
            {
               this.calculateRanges();
               if(_loc2_)
               {
                  this.partComponent.data = this.getThresholdData(this._rangePossible);
                  if(!_loc1_)
                  {
                     this.departmentImage.dynaBmpSourceName = this._data.departmentGfxIds[this._index];
                     if(_loc1_)
                     {
                     }
                  }
               }
               this.checkNavigation();
               if(_loc2_ || _loc2_)
               {
                  this.assignTexts();
                  if(_loc2_)
                  {
                  }
               }
               this.assignTooltips();
               if(_loc1_ && Boolean(this))
               {
               }
            }
            return;
            §§push(§§pop() + "_level1_big");
         }
         this.checkBuildingStatus();
         §§goto(addr34);
      }
      
      private function getThresholdData(param1:Number) : DepartmentThresholdBarVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:DepartmentThresholdBarVo = this._departmentThresholdBarVo[this._index].copy;
         if(!_loc3_)
         {
            _loc2_.previewValue = param1;
         }
         return _loc2_;
      }
      
      private function checkBuildingStatus() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc2_:ProfessionalDTO = null;
         if(!_loc6_)
         {
            if(this._infrastructureBuildings[this._index].billboardObjectVo.buildingDTO.professionals.length >= this._infrastructureBuildings[this._index].billboardObjectVo.buildingDTO.config.maxProfessionalAmount)
            {
               if(_loc5_)
               {
               }
               addr91:
               this.buildingStatusImage.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.buildingFull");
               addr96:
               var _loc3_:int = 0;
               for each(_loc2_ in this._infrastructureBuildings[this._index].billboardObjectVo.buildingDTO.professionals)
               {
                  if(!_loc6_)
                  {
                     if(_loc2_.lifetime == 0)
                     {
                        if(_loc6_ && _loc1_)
                        {
                        }
                        addr130:
                        break;
                     }
                     continue;
                  }
                  _loc1_ = true;
                  §§goto(addr130);
               }
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  if(_loc1_)
                  {
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§push(this.buildingStatusImage);
                        if(!_loc6_)
                        {
                           §§pop().dynaBmpSourceName = "people_indicator_expire";
                           if(_loc5_)
                           {
                           }
                        }
                        addr168:
                        §§pop().toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.buildingContractExpired");
                     }
                     §§goto(addr168);
                     §§push(this.buildingStatusImage);
                  }
               }
               addr89:
            }
            else
            {
               this.buildingStatusImage.visible = false;
               if(_loc5_)
               {
                  this.assignButton.enabled = true;
               }
            }
            return;
         }
         _loc1_ = false;
         if(!_loc6_)
         {
            this.assignButton.enabled = false;
            if(_loc6_)
            {
            }
            addr69:
            §§push(this.buildingStatusImage);
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               §§pop().visible = true;
               if(_loc5_)
               {
                  §§goto(addr89);
               }
               §§goto(addr96);
            }
            §§goto(addr91);
         }
         §§push(this.buildingStatusImage);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§pop().dynaBmpSourceName = "people_indicator_atttention";
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§goto(addr69);
            }
         }
         §§goto(addr91);
      }
      
      private function assignTexts() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.informationHeader);
            §§push(LocaUtils);
            §§push("rcl.playfielditems.name");
            §§push("rcl.playfielditems.name.");
            if(!_loc2_)
            {
               §§push(§§pop() + this._infrastructureBuildings[this._index].billboardObjectVo.buildingDTO.config.localeId);
               if(_loc1_)
               {
                  §§push(§§pop() + ".capital");
               }
            }
            §§pop().label = §§pop().getString(§§pop(),§§pop());
            if(_loc1_)
            {
            }
            §§goto(addr61);
         }
         this.assignButton.label = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.assign");
         addr61:
      }
      
      private function assignTooltips() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.barContainer.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.specialistImpact");
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr69);
         }
         §§push(this.assignButton);
         §§push(LocaUtils);
         §§push("rcl.tooltips.schoolBook");
         if(_loc2_)
         {
            addr53:
            §§push("");
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop() + §§pop());
            }
            §§pop().toolTip = §§pop().getString(§§pop(),§§pop());
            if(_loc2_ || _loc1_)
            {
               addr69:
               this.fireButton.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.fireSpecialist");
               if(!_loc1_)
               {
                  addr78:
                  this.toMarketButton.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.toMarket");
               }
               return;
            }
            §§goto(addr78);
         }
         §§goto(addr53);
         §§push("rcl.tooltips.schoolBook.hireSpecialist");
      }
      
      private function checkNavigation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(Boolean(this._infrastructureBuildings));
            if(_loc1_)
            {
               if(§§pop())
               {
                  if(_loc1_ || _loc2_)
                  {
                     §§pop();
                     addr75:
                     if(!_loc2_)
                     {
                        §§push(this._infrastructureBuildings.length > 1);
                     }
                     §§push(this.scrollRightButton);
                     if(_loc1_ || _loc2_)
                     {
                        §§push(this._index < this._infrastructureBuildings.length - 1);
                        if(_loc1_ || _loc1_)
                        {
                           §§pop().enabled = §§pop();
                           if(_loc1_ || _loc2_)
                           {
                              addr113:
                           }
                        }
                     }
                     else
                     {
                        addr127:
                        §§push(false);
                     }
                     §§pop().enabled = §§pop();
                  }
               }
            }
            if(§§pop())
            {
               if(_loc1_)
               {
                  §§push(this.scrollLeftButton);
                  if(_loc1_ || _loc2_)
                  {
                     §§push(this._index > 0);
                     if(_loc1_)
                     {
                        §§pop().enabled = §§pop();
                        if(!(_loc2_ && _loc2_))
                        {
                           §§goto(addr75);
                        }
                     }
                  }
                  addr117:
                  §§pop().enabled = §§pop();
                  if(!(_loc2_ && _loc1_))
                  {
                     §§goto(addr127);
                     §§push(this.scrollRightButton);
                  }
               }
               §§goto(addr113);
            }
            else
            {
               §§push(this.scrollLeftButton);
            }
            §§goto(addr117);
            §§push(false);
         }
      }
      
      private function handleAssignClick() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SchoolBookEvent = null;
         if(!_loc3_)
         {
            §§push(Boolean(this._infrastructureBuildings));
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§pop();
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     §§goto(addr50);
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         if(§§pop())
         {
            addr50:
            _loc1_ = new SchoolBookEvent(SchoolBookEvent.HIRE_PROFESSIONAL_TO_DEPARTMENT,true);
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.bid = this._infrastructureBuildings[this._index].billboardObjectVo.buildingDTO.id;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr91);
            }
            dispatchEvent(_loc1_);
            §§goto(addr91);
         }
         addr91:
         this._infrastructureBuildings[this._index] is InfrastructureBuildingFieldObject;
      }
      
      private function calculateRanges() : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc3_:ProfessionalAttributeDTO = null;
         var _loc4_:ProfessionalDTO = null;
         var _loc1_:Vector.<ProfessionalDTO> = this._infrastructureBuildings[this._index].billboardObjectVo.buildingDTO.professionals;
         var _loc2_:* = 0;
         var _loc5_:int = 0;
         var _loc6_:* = _loc1_;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc6_,_loc5_));
            if(_loc9_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(!(_loc10_ && Boolean(_loc1_)))
                  {
                     if(!_loc10_)
                     {
                        if(_loc9_ || Boolean(_loc1_))
                        {
                           _loc5_ = 0;
                           if(_loc9_ || Boolean(_loc3_))
                           {
                              _loc6_ = this._studentData.attributes;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc6_,_loc5_));
                                 break loop0;
                              }
                           }
                        }
                        §§goto(addr190);
                     }
                     §§goto(addr182);
                  }
                  addr182:
                  if(!(_loc10_ && Boolean(_loc2_)))
                  {
                     §§goto(addr190);
                  }
                  addr190:
               }
               _loc4_ = §§nextvalue(_loc5_,_loc6_);
               if(_loc4_)
               {
                  if(_loc9_)
                  {
                     var _loc7_:int = 0;
                     if(_loc9_)
                     {
                        for each(_loc3_ in _loc4_.attributes)
                        {
                           if(!(_loc10_ && Boolean(this)))
                           {
                              if(_loc3_.config.attributeType == ServerProfessionalConstants.ATTRIBUTE_PERCEPTION)
                              {
                                 if(!(_loc10_ && Boolean(_loc1_)))
                                 {
                                    §§push(_loc2_);
                                    if(_loc9_)
                                    {
                                       §§push(int(§§pop() + _loc3_.attributePoints));
                                    }
                                    _loc2_ = §§pop();
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               continue;
               this._rangePossible = _loc2_;
               return;
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc3_ = §§nextvalue(_loc5_,_loc6_);
               if(!_loc10_)
               {
                  if(_loc3_.config.attributeType != ServerProfessionalConstants.ATTRIBUTE_PERCEPTION)
                  {
                     continue;
                  }
                  if(_loc10_ && Boolean(this))
                  {
                     continue;
                  }
               }
               §§push(_loc2_);
               if(!_loc10_)
               {
                  §§push(int(§§pop() + _loc3_.attributePoints));
               }
               _loc2_ = §§pop();
               continue;
            }
            §§goto(addr181);
         }
      }
      
      private function get buildingRanges() : Array
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:ProfessionalAttributeDTO = null;
         var _loc3_:ConfigProfessionalAttributeThresholdDTO = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this._studentData.attributes)
         {
            if(_loc8_ || Boolean(this))
            {
               if(_loc2_.config.attributeType == ServerProfessionalConstants.ATTRIBUTE_PERCEPTION)
               {
                  if(!_loc9_)
                  {
                     var _loc6_:int = 0;
                     if(_loc8_)
                     {
                        for each(_loc3_ in _loc2_.config.attributeThresholds)
                        {
                           if(_loc8_)
                           {
                              if(_loc3_.type == ServerProfessionalConstants.SECURITY_RANGE)
                              {
                                 if(!(_loc9_ && Boolean(_loc2_)))
                                 {
                                    if(!_loc1_[_loc3_.value - 1])
                                    {
                                       if(_loc9_)
                                       {
                                          continue;
                                       }
                                       _loc1_[_loc3_.value - 1] = _loc3_.threshold;
                                       if(_loc9_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    else
                                    {
                                       if(_loc1_[_loc3_.value - 1] >= _loc3_.threshold)
                                       {
                                          continue;
                                       }
                                       if(!_loc8_)
                                       {
                                          continue;
                                       }
                                    }
                                    _loc1_[_loc3_.value - 1] = _loc3_.threshold;
                                    continue;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function set studentData(param1:ProfessionalDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._studentData))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr48);
         }
         this._studentData = param1;
         if(_loc3_)
         {
            this._dataIsDirty = true;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr48);
         }
         invalidateProperties();
         addr48:
      }
      
      private function scrollLeft() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            var _loc1_:* = this;
            §§push(_loc1_._index);
            if(_loc3_)
            {
               §§push(§§pop() - 1);
            }
            var _loc2_:* = §§pop();
            if(!_loc4_)
            {
               _loc1_._index = _loc2_;
            }
            if(_loc3_)
            {
               invalidateProperties();
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         this._dataIsDirty = true;
         addr51:
      }
      
      private function scrollRight() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc1_))
         {
            var _loc1_:* = this;
            §§push(_loc1_._index);
            if(_loc3_ || _loc3_)
            {
               §§push(§§pop() + 1);
            }
            var _loc2_:* = §§pop();
            if(_loc3_ || Boolean(this))
            {
               _loc1_._index = _loc2_;
            }
            if(_loc3_ || Boolean(this))
            {
               invalidateProperties();
               if(!_loc4_)
               {
                  this._dataIsDirty = true;
               }
            }
         }
      }
      
      private function handleFireProfessionalClick() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SchoolBookEvent = new SchoolBookEvent(SchoolBookEvent.FIRE_PROFESSIONAL,true);
         if(_loc3_ || _loc2_)
         {
            _loc1_.pDTO = this._studentData;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr49);
         }
         dispatchEvent(_loc1_);
         addr49:
      }
      
      private function handleInfoClick() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SchoolBookEvent = new SchoolBookEvent(SchoolBookEvent.SHOW_BUILDING_INFO,true);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.infrastructureFieldObject = this._data.infrastructureBuildings[this._index];
            if(_loc3_)
            {
            }
            §§goto(addr47);
         }
         dispatchEvent(_loc1_);
         addr47:
      }
      
      private function _SchoolBookEducationFinishedContentRight_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_BriskImageDynaLib1_c(),this._SchoolBookEducationFinishedContentRight_VGroup1_c()];
               if(_loc2_)
               {
                  §§goto(addr62);
               }
            }
            addr62:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  addr72:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _SchoolBookEducationFinishedContentRight_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "bg_blue_finished";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_schoolBook";
               if(_loc2_)
               {
               }
               addr54:
               _loc1_.height = 280;
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            §§goto(addr67);
         }
         _loc1_.width = 372;
         if(!_loc2_)
         {
            §§goto(addr54);
         }
         addr67:
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.paddingLeft = 10;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.paddingRight = 10;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.gap = 0;
                     if(_loc2_)
                     {
                        _loc1_.horizontalAlign = "center";
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                     addr101:
                     _loc1_.document = this;
                  }
               }
               addr96:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr101);
                  }
               }
            }
            _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_Group3_c(),this._SchoolBookEducationFinishedContentRight_HGroup1_c(),this._SchoolBookEducationFinishedContentRight_Group7_i(),this._SchoolBookEducationFinishedContentRight_HGroup2_c()];
            if(_loc2_)
            {
               §§goto(addr96);
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 40;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_HeaderComponentSmall1_i()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr69);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr69);
            }
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_HeaderComponentSmall1_i() : HeaderComponentSmall
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HeaderComponentSmall = new HeaderComponentSmall();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.textHAlign = "center";
               if(_loc3_ || Boolean(this))
               {
               }
               addr57:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr90);
               }
               this.informationHeader = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr90);
            }
            addr84:
            BindingManager.executeBindings(this,"informationHeader",this.informationHeader);
            §§goto(addr90);
         }
         _loc1_.bottom = 4;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "informationHeader";
            if(_loc3_)
            {
               §§goto(addr57);
            }
            addr90:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _SchoolBookEducationFinishedContentRight_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.verticalAlign = "top";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!_loc2_)
                     {
                        _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_Group4_c(),this._SchoolBookEducationFinishedContentRight_Group5_i(),this._SchoolBookEducationFinishedContentRight_Group6_c()];
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr98);
            }
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               addr95:
               _loc1_.document = this;
               §§goto(addr98);
            }
         }
         addr98:
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 41;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_DynamicImageButton1_i()];
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.styleName = "listLeft";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.addEventListener("click",this.__scrollLeftButton_click);
                     if(_loc3_)
                     {
                     }
                     addr69:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     this.scrollLeftButton = _loc1_;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  _loc1_.id = "scrollLeftButton";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
               §§goto(addr102);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr69);
            }
            §§goto(addr102);
         }
         BindingManager.executeBindings(this,"scrollLeftButton",this.scrollLeftButton);
         addr102:
         return _loc1_;
      }
      
      public function __scrollLeftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.scrollLeft();
         }
      }
      
      private function _SchoolBookEducationFinishedContentRight_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_BriskImageDynaLib2_c(),this._SchoolBookEducationFinishedContentRight_BriskImageDynaLib3_i(),this._SchoolBookEducationFinishedContentRight_BriskImageDynaLib4_i(),this._SchoolBookEducationFinishedContentRight_Button1_c(),this._SchoolBookEducationFinishedContentRight_BriskMCDynaLib1_c()];
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.id = "buildingContainer";
         if(!(_loc3_ && Boolean(this)))
         {
            addr61:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr93:
                  BindingManager.executeBindings(this,"buildingContainer",this.buildingContainer);
               }
               §§goto(addr99);
            }
            this.buildingContainer = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr93);
            }
            addr99:
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      private function _SchoolBookEducationFinishedContentRight_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "architect_blueprint_big";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr46);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc3_)
         {
            addr46:
            _loc1_.id = "buildingImage";
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr68:
                     _loc1_.document = this;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr83);
                  }
               }
            }
            this.buildingImage = _loc1_;
            if(_loc2_)
            {
               §§goto(addr83);
            }
            addr83:
            BindingManager.executeBindings(this,"buildingImage",this.buildingImage);
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _SchoolBookEducationFinishedContentRight_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.top = -10;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.right = -10;
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_schoolBook";
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr51);
            }
            §§goto(addr83);
         }
         addr51:
         _loc1_.visible = false;
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "buildingStatusImage";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr93);
               }
               §§goto(addr83);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr83:
            this.buildingStatusImage = _loc1_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"buildingStatusImage",this.buildingStatusImage);
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_Button1_c() : Button
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Button = new Button();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "iButton";
            if(!_loc3_)
            {
               _loc1_.bottom = 16;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.right = 13;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.width = 16;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.height = 16;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.addEventListener("click",this.___SchoolBookEducationFinishedContentRight_Button1_click);
            if(_loc3_)
            {
            }
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr95);
            }
         }
         addr95:
         _loc1_.document = this;
         return _loc1_;
      }
      
      public function ___SchoolBookEducationFinishedContentRight_Button1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleInfoClick();
         }
      }
      
      private function _SchoolBookEducationFinishedContentRight_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc2_)
               {
               }
               §§goto(addr71);
            }
            _loc1_.top = -2;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr68:
                  _loc1_.document = this;
                  §§goto(addr71);
               }
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 41;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_DynamicImageButton2_i()];
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr73);
            }
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr63);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "listRight";
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__scrollRightButton_click);
               if(_loc2_)
               {
               }
               §§goto(addr105);
            }
            addr63:
            _loc1_.id = "scrollRightButton";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr90:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr111);
                  }
               }
            }
            this.scrollRightButton = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr105:
               BindingManager.executeBindings(this,"scrollRightButton",this.scrollRightButton);
            }
            addr111:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      public function __scrollRightButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.scrollRight();
         }
      }
      
      private function _SchoolBookEducationFinishedContentRight_Group7_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.height = 42;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_Group8_c(),this._SchoolBookEducationFinishedContentRight_SecurityBarPartComponent1_i()];
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.id = "barContainer";
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr78:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr83:
                  this.barContainer = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     addr93:
                     BindingManager.executeBindings(this,"barContainer",this.barContainer);
                  }
               }
               addr99:
               return _loc1_;
            }
            §§goto(addr93);
         }
         §§goto(addr83);
      }
      
      private function _SchoolBookEducationFinishedContentRight_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.left = -4;
                  if(_loc2_)
                  {
                  }
               }
               addr73:
               _loc1_.document = this;
            }
            §§goto(addr76);
         }
         _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_BriskImageDynaLib5_c(),this._SchoolBookEducationFinishedContentRight_BriskImageDynaLib6_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _SchoolBookEducationFinishedContentRight_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "batchbase_green";
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc3_)
                  {
                     _loc1_.top = 12;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               addr73:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "small_badges";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "";
               if(!_loc2_)
               {
                  _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
                  if(!_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.top = 0;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     addr99:
                     this.departmentImage = _loc1_;
                     if(_loc3_ || Boolean(this))
                     {
                        addr109:
                        BindingManager.executeBindings(this,"departmentImage",this.departmentImage);
                     }
                  }
                  _loc1_.id = "departmentImage";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr109);
                     }
                     §§goto(addr99);
                  }
               }
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr99);
               }
               §§goto(addr109);
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_SecurityBarPartComponent1_i() : SecurityBarPartComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SecurityBarPartComponent = new SecurityBarPartComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 290;
            if(!_loc3_)
            {
               _loc1_.right = 14;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "partComponent";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr83);
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr83);
            }
         }
         addr78:
         this.partComponent = _loc1_;
         if(!_loc3_)
         {
            addr83:
            BindingManager.executeBindings(this,"partComponent",this.partComponent);
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _SchoolBookEducationFinishedContentRight_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
            }
            addr85:
            _loc1_.document = this;
            §§goto(addr88);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._SchoolBookEducationFinishedContentRight_MultistateButton1_i(),this._SchoolBookEducationFinishedContentRight_MultistateButton2_i(),this._SchoolBookEducationFinishedContentRight_MultistateButton3_i()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            addr88:
            return _loc1_;
         }
         §§goto(addr85);
      }
      
      private function _SchoolBookEducationFinishedContentRight_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.libNameLeft = "gui_popups_schoolBook";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.imageNameLeft = "white_x_icon";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.styleName = "abort";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr107);
            }
            _loc1_.width = 42;
            if(_loc3_)
            {
               _loc1_.addEventListener("click",this.__fireButton_click);
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "fireButton";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr96:
                  this.fireButton = _loc1_;
                  if(!_loc2_)
                  {
                     addr101:
                     BindingManager.executeBindings(this,"fireButton",this.fireButton);
                  }
               }
            }
            addr107:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr96);
         }
         §§goto(addr101);
      }
      
      public function __fireButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleFireProfessionalClick();
         }
      }
      
      private function _SchoolBookEducationFinishedContentRight_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.libNameLeft = "gui_popups_FriendBook";
            if(_loc3_)
            {
               _loc1_.imageNameLeft = "button_icon_checkmark";
               if(_loc2_)
               {
               }
               §§goto(addr40);
            }
            _loc1_.width = 200;
            if(_loc3_)
            {
               §§goto(addr40);
            }
            §§goto(addr59);
         }
         this.assignButton = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr106);
         }
         addr40:
         _loc1_.addEventListener("click",this.__assignButton_click);
         if(!(_loc2_ && _loc2_))
         {
            addr59:
            _loc1_.id = "assignButton";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  addr106:
                  BindingManager.executeBindings(this,"assignButton",this.assignButton);
               }
            }
         }
         return _loc1_;
      }
      
      public function __assignButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.handleAssignClick();
         }
      }
      
      private function _SchoolBookEducationFinishedContentRight_MultistateButton3_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.libNameLeft = "gui_popups_schoolBook";
            if(_loc3_ || _loc3_)
            {
               _loc1_.imageNameLeft = "white_x_icon";
               if(!_loc2_)
               {
                  _loc1_.includeInLayout = false;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.visible = false;
                     if(_loc3_)
                     {
                        _loc1_.width = 42;
                        if(!(_loc2_ && _loc3_))
                        {
                           _loc1_.id = "toMarketButton";
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                        if(!_loc1_.document)
                        {
                           if(!_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc3_ || _loc2_)
                              {
                              }
                              §§goto(addr120);
                           }
                        }
                     }
                  }
                  this.toMarketButton = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr120);
               }
            }
         }
         BindingManager.executeBindings(this,"toMarketButton",this.toMarketButton);
         addr120:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get assignButton() : MultistateButton
      {
         return this._1474880769assignButton;
      }
      
      public function set assignButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1474880769assignButton;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1474880769assignButton = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"assignButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get barContainer() : Group
      {
         return this._2075077202barContainer;
      }
      
      public function set barContainer(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2075077202barContainer;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._2075077202barContainer = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"barContainer",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get buildingContainer() : Group
      {
         return this._319890477buildingContainer;
      }
      
      public function set buildingContainer(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._319890477buildingContainer;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._319890477buildingContainer = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildingContainer",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get buildingImage() : BriskImageDynaLib
      {
         return this._400476409buildingImage;
      }
      
      public function set buildingImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._400476409buildingImage;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._400476409buildingImage = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildingImage",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get buildingStatusImage() : BriskImageDynaLib
      {
         return this._1352707381buildingStatusImage;
      }
      
      public function set buildingStatusImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1352707381buildingStatusImage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1352707381buildingStatusImage = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildingStatusImage",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get departmentImage() : BriskImageDynaLib
      {
         return this._453556521departmentImage;
      }
      
      public function set departmentImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._453556521departmentImage;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._453556521departmentImage = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentImage",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get fireButton() : MultistateButton
      {
         return this._1112078072fireButton;
      }
      
      public function set fireButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1112078072fireButton;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1112078072fireButton = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fireButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get informationHeader() : HeaderComponentSmall
      {
         return this._1846981337informationHeader;
      }
      
      public function set informationHeader(param1:HeaderComponentSmall) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1846981337informationHeader;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1846981337informationHeader = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"informationHeader",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get partComponent() : SecurityBarPartComponent
      {
         return this._1724029514partComponent;
      }
      
      public function set partComponent(param1:SecurityBarPartComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1724029514partComponent;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._1724029514partComponent = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"partComponent",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeftButton() : DynamicImageButton
      {
         return this._75450170scrollLeftButton;
      }
      
      public function set scrollLeftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._75450170scrollLeftButton;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._75450170scrollLeftButton = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeftButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRightButton() : DynamicImageButton
      {
         return this._1993162593scrollRightButton;
      }
      
      public function set scrollRightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1993162593scrollRightButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1993162593scrollRightButton = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRightButton",_loc2_,param1));
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get toMarketButton() : MultistateButton
      {
         return this._1423635287toMarketButton;
      }
      
      public function set toMarketButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1423635287toMarketButton;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"toMarketButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1423635287toMarketButton = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr59);
         }
         §§goto(addr65);
      }
   }
}

