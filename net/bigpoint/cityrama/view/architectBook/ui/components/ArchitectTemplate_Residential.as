package net.bigpoint.cityrama.view.architectBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintImageValueVO;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.CenterItemDataVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.VerifiedBlueprintVo;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.ArchitectResidentListSkin;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BuildingConstructionStepsComponent;
   import net.bigpoint.cityrama.view.common.components.BuildingCostComponent;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class ArchitectTemplate_Residential extends Group
   {
      public static const NAME:String = "ArchitectTemplate_Residential";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || ArchitectTemplate_Residential)
      {
         NAME = "ArchitectTemplate_Residential";
      }
      
      private var _597326554buildNowButton:MultistateButton;
      
      private var _1364013995center:DetailsCenterComponent;
      
      private var _1976000313constructionStepsComponent:BuildingConstructionStepsComponent;
      
      private var _1253508016costComponent:BuildingCostComponent;
      
      private var _1163225682cycleLabel:LocaLabel;
      
      private var _2034685672cycleLengthLabel:LocaLabel;
      
      private var _1768900535effectFeatureButton:DynamicImageButton;
      
      private var _713468034effectHeader:PostitHeaderComponent;
      
      private var _911984155effectsComponent:StickyNoteComponent;
      
      private var _1840699177energyGroup:HGroup;
      
      private var _1464688417energyIcon:BriskImageDynaLib;
      
      private var _1836601012energyLabel:LocaLabel;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _899936824moodGroup:HGroup;
      
      private var _306079728moodIcon:BriskImageDynaLib;
      
      private var _895838659moodLabel:LocaLabel;
      
      private var _1419001267outcomeGroup:StickyNoteComponent;
      
      private var _1023176577outcomeHeader:PostitHeaderComponent;
      
      private var _844949286outputImage:BriskImageDynaLib;
      
      private var _842535309outputLabel:LocaLabel;
      
      private var _414639265possibleOutcome:HGroup;
      
      private var _276043379residentComponent:StickyNoteComponent;
      
      private var _814154328residentFeatureButton:DynamicImageButton;
      
      private var _1013833725residentHeader:PostitHeaderComponent;
      
      private var _1961678079residentInfoGroup:HGroup;
      
      private var _311670258residentList:List;
      
      private var _517409340residentTotaLabel:LocaLabel;
      
      private var _2124045603residents:HGroup;
      
      private var _188635812restrictionFeatureButton:DynamicImageButton;
      
      private var _294445069restrictionGfx:BriskImageDynaLib;
      
      private var _505777645restrictionGroup:StickyNoteComponent;
      
      private var _1516951929restrictionHeader:PostitHeaderComponent;
      
      private var _538066039restrictionName:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintVo;
      
      private var _veryData:VerifiedBlueprintVo;
      
      public function ArchitectTemplate_Residential()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc2_ && _loc1_)
                  {
                  }
                  §§goto(addr75);
               }
            }
            this.percentHeight = 100;
            if(_loc2_)
            {
            }
            §§goto(addr75);
         }
         this.mxmlContent = [this._ArchitectTemplate_Residential_HGroup1_c(),this._ArchitectTemplate_Residential_Group2_c(),this._ArchitectTemplate_Residential_VGroup2_c(),this._ArchitectTemplate_Residential_Group3_c()];
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr75);
         }
         addr75:
         this.addEventListener("creationComplete",this.___ArchitectTemplate_Residential_Group1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && _loc2_))
         {
            this.effectHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            if(_loc5_ || Boolean(this))
            {
               this.outcomeHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.rentoutcome");
            }
         }
         §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.residents"));
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!_loc4_)
         {
            this.residentHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.residents");
            if(_loc5_ || _loc2_)
            {
               this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
               if(!_loc4_)
               {
                  this.buildNowButton.addEventListener(MouseEvent.CLICK,this.handleBuildClick);
                  if(_loc5_ || Boolean(this))
                  {
                  }
               }
               addr134:
               this.setTapes();
               if(_loc5_ || _loc2_)
               {
                  this.setupCenter();
                  if(_loc5_)
                  {
                     addr147:
                     this.updateAll();
                  }
               }
            }
            §§goto(addr149);
         }
         this.residentFeatureButton.visible = this.residentFeatureButton.enabled = false;
         if(_loc5_)
         {
            this.restrictionFeatureButton.enabled = this.restrictionFeatureButton.visible = false;
            if(_loc5_ || Boolean(param1))
            {
               §§goto(addr134);
            }
            addr149:
            return;
         }
         §§goto(addr147);
      }
      
      private function handleBuildClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            dispatchEvent(new Event("buildNow"));
         }
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            dispatchEvent(new Event("effectFeatureClick"));
         }
      }
      
      private function handleResidentFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            dispatchEvent(new Event("residentFeatureClick"));
         }
      }
      
      private function handleRestrictionFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            dispatchEvent(new Event("restrictionFeatureClick"));
         }
      }
      
      public function setData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._data = param1.bluePrintVO;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr44);
         }
         this._veryData = param1;
         if(!_loc2_)
         {
            §§goto(addr44);
         }
         addr44:
         invalidateProperties();
      }
      
      private function updateAll() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.flavorText);
            §§push(LocaUtils);
            §§push("rcl.playfielditems.shortdescription");
            §§push("rcl.playfielditems.shortdescription.");
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(§§pop() + this._data.configObj.localeId);
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(_loc3_ || _loc3_)
            {
               addr237:
               §§push(this._veryData.buildableLandVO.visualName);
               if(_loc3_)
               {
                  if(§§pop() != "")
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(this.restrictionGfx);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           addr135:
                           §§push(this._veryData);
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              §§push(§§pop().buildableLandVO);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(§§pop().visualLibName);
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(!(_loc2_ && Boolean(_loc1_)))
                                    {
                                       §§push(this.restrictionGfx);
                                       if(!_loc2_)
                                       {
                                          §§push(this._veryData);
                                          if(_loc3_ || Boolean(_loc1_))
                                          {
                                             §§push(§§pop().buildableLandVO);
                                             if(_loc3_ || _loc3_)
                                             {
                                                §§push(§§pop().visualName);
                                                if(_loc3_)
                                                {
                                                   §§pop().dynaBmpSourceName = §§pop();
                                                   addr359:
                                                   addr337:
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      §§push(this.restrictionGfx);
                                                   }
                                                   this.setEffects();
                                                   if(!_loc2_)
                                                   {
                                                      addr363:
                                                      §§push(this.outputLabel);
                                                      §§push(this._data.minOutput + "  -  ");
                                                      if(!_loc2_)
                                                      {
                                                         §§push(§§pop() + this._data.maxOutput);
                                                      }
                                                      §§pop().text = §§pop();
                                                   }
                                                   var _loc1_:* = this._data.baseOutPutType;
                                                   if(!(_loc2_ && Boolean(this)))
                                                   {
                                                      §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                                      if(_loc3_)
                                                      {
                                                         §§push(_loc1_);
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            if(§§pop() === §§pop())
                                                            {
                                                               if(!(_loc3_ || Boolean(_loc1_)))
                                                               {
                                                                  addr492:
                                                                  §§push(1);
                                                                  if(!(_loc3_ || _loc3_))
                                                                  {
                                                                     addr508:
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                                               if(!(_loc2_ && _loc2_))
                                                               {
                                                                  §§push(_loc1_);
                                                                  if(_loc3_ || _loc3_)
                                                                  {
                                                                     if(§§pop() === §§pop())
                                                                     {
                                                                        if(_loc3_)
                                                                        {
                                                                           §§goto(addr492);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                                                     }
                                                                     addr505:
                                                                     §§push(2);
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§goto(addr508);
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr513);
                                                         }
                                                         §§goto(addr504);
                                                      }
                                                      addr504:
                                                      if(§§pop() === §§pop())
                                                      {
                                                         §§goto(addr505);
                                                      }
                                                      else
                                                      {
                                                         §§push(3);
                                                      }
                                                      addr513:
                                                      switch(§§pop())
                                                      {
                                                         case 0:
                                                            §§push(this.outputImage);
                                                            if(!(_loc2_ && _loc2_))
                                                            {
                                                               §§push("pp_icon");
                                                               if(!(_loc2_ && Boolean(_loc1_)))
                                                               {
                                                                  §§pop().dynaBmpSourceName = §§pop();
                                                                  if(_loc3_)
                                                                  {
                                                                     addr517:
                                                                     this.residentTotaLabel.text = String(this._data.configObj.maxResidents);
                                                                     if(_loc3_ || _loc2_)
                                                                     {
                                                                        this.residentList.dataProvider = this._veryData.residentVoList;
                                                                        if(_loc3_ || _loc3_)
                                                                        {
                                                                        }
                                                                        addr572:
                                                                        this.setTooltips();
                                                                        break;
                                                                     }
                                                                  }
                                                                  break;
                                                               }
                                                               addr553:
                                                               this.cycleLabel.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.every");
                                                               if(!_loc2_)
                                                               {
                                                                  this.cycleLengthLabel.text = LocaUtils.getDuration(this._data.runtime);
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§goto(addr572);
                                                                  }
                                                               }
                                                               break;
                                                            }
                                                            addr405:
                                                            §§push("ep_icon");
                                                            if(!_loc3_)
                                                            {
                                                               addr421:
                                                               §§pop().dynaBmpSourceName = §§pop();
                                                               if(_loc2_ && Boolean(this))
                                                               {
                                                               }
                                                               break;
                                                            }
                                                            §§goto(addr517);
                                                            §§pop().dynaBmpSourceName = §§pop();
                                                            if(!(_loc2_ && _loc3_))
                                                            {
                                                               §§goto(addr517);
                                                            }
                                                            §§goto(addr553);
                                                         case 1:
                                                            §§push(this.outputImage);
                                                            if(_loc3_)
                                                            {
                                                               §§goto(addr405);
                                                            }
                                                            else
                                                            {
                                                               addr420:
                                                               §§push("layer_cc_icon");
                                                            }
                                                            §§goto(addr421);
                                                         case 2:
                                                            §§goto(addr420);
                                                            §§push(this.outputImage);
                                                         default:
                                                            §§goto(addr517);
                                                      }
                                                      return;
                                                      §§push(_loc1_);
                                                   }
                                                   §§push(0);
                                                   if(_loc2_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr513);
                                                   addr377:
                                                }
                                             }
                                          }
                                       }
                                    }
                                    addr348:
                                    this.constructionStepsComponent.setData(this._veryData.materialVOList);
                                    addr346:
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       §§goto(addr359);
                                    }
                                    §§goto(addr363);
                                 }
                                 addr137:
                                 §§pop().toolTip = §§pop();
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push(this.restrictionGroup);
                                       if(!(_loc2_ && Boolean(_loc1_)))
                                       {
                                          §§push(true);
                                          if(_loc3_ || _loc3_)
                                          {
                                             §§pop().visible = §§pop();
                                             if(_loc2_)
                                             {
                                             }
                                             addr306:
                                             if(!this._data.hasConstructionSteps)
                                             {
                                                if(_loc3_ || Boolean(this))
                                                {
                                                   addr317:
                                                   §§push(this.constructionStepsComponent);
                                                   if(_loc3_)
                                                   {
                                                      §§push("noSteps");
                                                      if(_loc3_ || _loc3_)
                                                      {
                                                         §§pop().currentState = §§pop();
                                                         if(_loc3_ || _loc3_)
                                                         {
                                                            §§goto(addr337);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr346);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr343:
                                                         §§pop().currentState = §§pop();
                                                         if(_loc3_)
                                                         {
                                                            §§goto(addr346);
                                                         }
                                                      }
                                                      §§goto(addr377);
                                                   }
                                                }
                                                §§goto(addr363);
                                             }
                                             else
                                             {
                                                §§push(this.constructionStepsComponent);
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr343);
                                                   §§push("hasSteps");
                                                }
                                             }
                                             §§goto(addr348);
                                          }
                                          addr300:
                                          this.costComponent.setData(this._veryData.costVOList);
                                          addr298:
                                          if(!_loc2_)
                                          {
                                             §§goto(addr306);
                                          }
                                          §§goto(addr359);
                                       }
                                       addr183:
                                       §§pop().visible = §§pop();
                                       if(_loc3_ || _loc3_)
                                       {
                                       }
                                       §§goto(addr298);
                                    }
                                    §§goto(addr359);
                                 }
                                 addr250:
                                 §§push(this.costComponent);
                                 if(!_loc2_)
                                 {
                                    §§push("noCosts");
                                    if(!_loc2_)
                                    {
                                       §§pop().currentState = §§pop();
                                       if(_loc3_ || Boolean(_loc1_))
                                       {
                                          §§push(this.costComponent);
                                          if(_loc2_)
                                          {
                                             addr289:
                                             §§push("hasCosts");
                                          }
                                          §§goto(addr317);
                                       }
                                       §§goto(addr306);
                                    }
                                    §§pop().currentState = §§pop();
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§goto(addr298);
                                    }
                                    §§goto(addr317);
                                 }
                                 §§pop().invalidateProperties();
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr306);
                              }
                              addr136:
                              §§goto(addr137);
                              §§push(§§pop().toolTip);
                           }
                           §§goto(addr136);
                           §§push(§§pop().buildableLandVO);
                        }
                        §§goto(addr135);
                        §§push(this._veryData);
                     }
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr183);
                  §§push(false);
               }
               §§push(§§pop() == BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(!(_loc2_ && _loc3_))
               {
                  addr247:
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr250);
                     }
                     §§goto(addr348);
                  }
                  else
                  {
                     §§push(this.costComponent);
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr289);
                     }
                  }
                  §§goto(addr300);
               }
               §§goto(addr306);
            }
            addr232:
            §§push(this._data);
            if(_loc3_)
            {
               addr236:
               §§goto(addr237);
               §§push(§§pop().state);
            }
            §§goto(addr306);
         }
         §§push(this._data);
         if(_loc3_ || Boolean(_loc1_))
         {
            §§push(§§pop().state);
            if(!(_loc2_ && _loc2_))
            {
               §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
               if(_loc3_)
               {
                  §§push(§§pop() == §§pop());
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!§§pop())
                     {
                        if(_loc3_)
                        {
                           §§pop();
                           if(!(_loc2_ && _loc2_))
                           {
                              §§goto(addr232);
                           }
                           §§goto(addr306);
                        }
                     }
                     §§goto(addr247);
                  }
                  §§goto(addr306);
               }
            }
            §§goto(addr237);
         }
         §§goto(addr236);
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._veryData = param1;
            if(!(_loc3_ && _loc2_))
            {
               invalidateProperties();
            }
         }
      }
      
      public function get data() : BlueprintVo
      {
         return this._data;
      }
      
      private function setTooltips() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowLeft"));
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight"));
         if(_loc3_ || Boolean(this))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc3_)
         {
            §§push(this.center);
            if(!(_loc4_ && _loc1_))
            {
               §§push("tooltipLeftScroll");
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(_loc1_);
                  if(_loc3_ || _loc3_)
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     §§goto(addr180);
                  }
                  §§goto(addr68);
               }
               addr67:
               addr68:
               §§pop().setStyle(§§pop(),§§pop());
               if(!_loc4_)
               {
                  this.possibleOutcome.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.outcome");
                  if(_loc3_)
                  {
                     this.residents.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.residents.total");
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr201);
               }
               addr180:
               if(!_loc4_)
               {
                  §§push(this.center);
               }
               this.energyGroup.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.energy");
               if(_loc3_ || Boolean(this))
               {
                  addr201:
                  this.moodGroup.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.mood");
                  if(_loc4_ && _loc1_)
                  {
                  }
                  §§goto(addr222);
               }
               this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
               addr222:
               return;
               §§push(_loc2_);
            }
            §§goto(addr67);
            §§push("tooltipRightScroll");
         }
         §§push(this._data);
         if(_loc3_ || _loc1_)
         {
            §§push(§§pop().permissionBuyable);
            if(!(_loc4_ && _loc1_))
            {
               addr154:
               §§push(§§pop());
               if(!(_loc4_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc4_ && _loc1_)
                     {
                     }
                     addr153:
                     §§push(!§§pop());
                  }
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr201);
               }
               this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
               if(!(_loc4_ && _loc2_))
               {
                  this.residentFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.residents");
                  if(_loc3_)
                  {
                     §§goto(addr180);
                  }
               }
               §§goto(addr201);
            }
            §§pop();
            if(!(_loc4_ && _loc1_))
            {
               §§push(this._data);
            }
            §§goto(addr201);
         }
         §§push(§§pop().locked);
         if(!(_loc4_ && _loc1_))
         {
            §§goto(addr153);
         }
         §§goto(addr154);
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.commitProperties();
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         this.setupCenter();
         if(_loc1_)
         {
            this.setTooltips();
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         this.updateAll();
         addr41:
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && _loc3_))
         {
            §§push(this._data);
            if(_loc4_)
            {
               §§push(§§pop().state);
               if(!(_loc5_ && _loc2_))
               {
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(!_loc5_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(this.buildNowButton);
                           if(_loc4_ || _loc1_)
                           {
                              §§push(true);
                              if(_loc4_)
                              {
                                 §§pop().enabled = §§pop();
                                 if(_loc4_)
                                 {
                                    §§push(this.buildNowButton);
                                    if(!_loc5_)
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(!_loc5_)
                                       {
                                          §§pop().label = §§pop();
                                          if(_loc4_)
                                          {
                                             §§push(this.buildNowButton);
                                             if(!_loc5_)
                                             {
                                                §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                                if(!_loc5_)
                                                {
                                                   §§pop().toolTip = §§pop();
                                                   if(_loc4_)
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(!(_loc5_ && _loc2_))
                                                      {
                                                         §§push("button_icon_build");
                                                         if(!(_loc5_ && _loc1_))
                                                         {
                                                            §§pop().imageNameLeft = §§pop();
                                                            if(_loc5_)
                                                            {
                                                            }
                                                            addr394:
                                                            §§push(this.buildNowButton);
                                                            if(_loc4_ || _loc3_)
                                                            {
                                                               addr403:
                                                               §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                                               if(_loc4_)
                                                               {
                                                                  addr409:
                                                                  §§pop().toolTip = §§pop();
                                                                  addr545:
                                                                  if(_loc4_)
                                                                  {
                                                                     addr412:
                                                                     §§push(this.buildNowButton);
                                                                     if(_loc4_ || _loc3_)
                                                                     {
                                                                     }
                                                                     addr519:
                                                                     addr521:
                                                                     §§push(Boolean(this.buildNowButton.enabled));
                                                                     if(!_loc5_)
                                                                     {
                                                                        addr544:
                                                                        if(§§pop())
                                                                        {
                                                                           if(!(_loc5_ && _loc3_))
                                                                           {
                                                                              addr534:
                                                                              §§pop();
                                                                              addr537:
                                                                              §§push(this._data.state);
                                                                           }
                                                                        }
                                                                        §§pop().showPlus = §§pop();
                                                                     }
                                                                     addr543:
                                                                     §§goto(addr544);
                                                                     §§push(!§§pop());
                                                                  }
                                                                  var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                                                  var _loc2_:* = false;
                                                                  if(_loc4_)
                                                                  {
                                                                     §§push(this._data);
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§goto(addr593);
                                                                     }
                                                                     if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                                                     {
                                                                        if(!(_loc5_ && _loc2_))
                                                                        {
                                                                           addr593:
                                                                           §§push(§§pop().permissionBuyable);
                                                                           if(_loc4_ || Boolean(this))
                                                                           {
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    §§push(this._data);
                                                                                 }
                                                                              }
                                                                           }
                                                                           _loc2_ = §§pop();
                                                                           if(_loc5_)
                                                                           {
                                                                           }
                                                                           return;
                                                                           §§push(true);
                                                                        }
                                                                        §§goto(addr593);
                                                                     }
                                                                  }
                                                                  _loc1_.blueprintVO = this._data;
                                                                  if(!_loc5_)
                                                                  {
                                                                     this.center.data = _loc1_;
                                                                  }
                                                                  §§goto(addr593);
                                                               }
                                                               addr538:
                                                               §§push(§§pop() == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                               if(!_loc5_)
                                                               {
                                                                  §§goto(addr543);
                                                               }
                                                               §§goto(addr544);
                                                            }
                                                            addr458:
                                                            §§push(this._data);
                                                            if(_loc4_)
                                                            {
                                                               §§push(§§pop().locked);
                                                               if(_loc4_)
                                                               {
                                                                  addr465:
                                                                  §§push(!§§pop());
                                                                  if(!_loc5_)
                                                                  {
                                                                     addr468:
                                                                     §§pop().enabled = §§pop();
                                                                     if(_loc4_)
                                                                     {
                                                                        addr471:
                                                                        §§push(this.buildNowButton);
                                                                        if(!(_loc5_ && Boolean(this)))
                                                                        {
                                                                           addr480:
                                                                           §§push(this._data);
                                                                           if(_loc5_)
                                                                           {
                                                                           }
                                                                        }
                                                                        §§goto(addr537);
                                                                     }
                                                                     §§goto(addr545);
                                                                  }
                                                                  §§goto(addr544);
                                                               }
                                                               addr511:
                                                               §§pop();
                                                               if(!(_loc5_ && _loc3_))
                                                               {
                                                                  §§goto(addr519);
                                                               }
                                                               §§goto(addr537);
                                                            }
                                                            §§push(§§pop().userCanAfford);
                                                            if(!(_loc5_ && _loc3_))
                                                            {
                                                               §§push(!§§pop());
                                                               if(!(_loc5_ && _loc3_))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!_loc5_)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc4_ || _loc3_)
                                                                        {
                                                                           §§goto(addr511);
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr544);
                                                               }
                                                            }
                                                            §§goto(addr534);
                                                         }
                                                         addr117:
                                                         §§pop().libNameLeft = §§pop();
                                                         if(_loc4_ || _loc3_)
                                                         {
                                                            addr318:
                                                            §§push(this.buildNowButton);
                                                            if(!(_loc5_ && Boolean(_loc1_)))
                                                            {
                                                               §§push(this.buildNowButton);
                                                               if(_loc4_ || _loc2_)
                                                               {
                                                                  §§push("");
                                                                  if(!_loc5_)
                                                                  {
                                                                     addr260:
                                                                     §§push(§§pop());
                                                                     if(_loc4_ || Boolean(this))
                                                                     {
                                                                        var _loc3_:* = §§pop();
                                                                        if(_loc4_)
                                                                        {
                                                                           §§pop().libNameRight = §§pop();
                                                                           if(!(_loc5_ && _loc2_))
                                                                           {
                                                                              §§push(_loc3_);
                                                                              if(!(_loc5_ && _loc3_))
                                                                              {
                                                                                 if(_loc4_ || _loc2_)
                                                                                 {
                                                                                 }
                                                                                 addr354:
                                                                                 §§pop().toolTip = §§pop();
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    addr357:
                                                                                    §§goto(addr412);
                                                                                 }
                                                                                 §§goto(addr545);
                                                                              }
                                                                              §§goto(addr538);
                                                                           }
                                                                           addr262:
                                                                           if(_loc4_ || Boolean(this))
                                                                           {
                                                                              §§pop().imageNameLeft = §§pop();
                                                                              if(!(_loc5_ && Boolean(this)))
                                                                              {
                                                                                 §§push(this._data);
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    §§push(§§pop().state);
                                                                                    if(_loc5_ && _loc2_)
                                                                                    {
                                                                                    }
                                                                                    addr363:
                                                                                    if(§§pop() == BlueprintVo.STATE_PERMISSION_AVAILABLE)
                                                                                    {
                                                                                       if(_loc5_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr412);
                                                                                 }
                                                                              }
                                                                              §§goto(addr545);
                                                                           }
                                                                           §§goto(addr538);
                                                                        }
                                                                        addr261:
                                                                        §§goto(addr262);
                                                                        §§push(_loc3_);
                                                                     }
                                                                     §§pop().libNameLeft = §§pop();
                                                                     §§goto(addr261);
                                                                  }
                                                                  addr259:
                                                                  _loc3_ = §§pop();
                                                                  §§goto(addr260);
                                                               }
                                                               else
                                                               {
                                                                  addr257:
                                                                  §§push("");
                                                               }
                                                               §§goto(addr259);
                                                               §§push(§§pop());
                                                            }
                                                            §§push("dd_button_icon");
                                                            if(_loc4_)
                                                            {
                                                               addr321:
                                                               §§pop().imageNameRight = §§pop();
                                                               if(_loc5_)
                                                               {
                                                               }
                                                               §§goto(addr357);
                                                            }
                                                            else
                                                            {
                                                               addr371:
                                                               §§pop().imageNameRight = §§pop();
                                                               if(_loc4_ || _loc2_)
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr412);
                                                         }
                                                         §§goto(addr394);
                                                      }
                                                      addr388:
                                                      §§push(false);
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      §§goto(addr412);
                                                   }
                                                   §§push(this.buildNowButton);
                                                   if(_loc4_)
                                                   {
                                                      addr370:
                                                      §§goto(addr371);
                                                      §§push("layer_cc_icon");
                                                   }
                                                   §§goto(addr458);
                                                }
                                             }
                                             else
                                             {
                                                addr194:
                                                §§push(true);
                                                if(!_loc5_)
                                                {
                                                   §§pop().enabled = §§pop();
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(_loc4_)
                                                      {
                                                      }
                                                      addr333:
                                                      §§push(true);
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      §§goto(addr465);
                                                   }
                                                   §§goto(addr394);
                                                }
                                             }
                                             §§pop().showSparkle = §§pop();
                                             if(_loc4_)
                                             {
                                                §§goto(addr394);
                                             }
                                             §§goto(addr471);
                                          }
                                          addr244:
                                          §§push(this.buildNowButton);
                                          if(_loc5_)
                                          {
                                          }
                                          §§goto(addr370);
                                       }
                                       §§pop().imageNameRight = §§pop();
                                       if(!(_loc5_ && Boolean(this)))
                                       {
                                          §§goto(addr412);
                                       }
                                       §§goto(addr538);
                                    }
                                    addr421:
                                    §§push(this.buildNowButton);
                                    if(_loc4_ || _loc3_)
                                    {
                                       addr430:
                                       §§push(Boolean(§§pop().enabled));
                                       if(_loc4_ || Boolean(this))
                                       {
                                          §§push(§§pop());
                                          if(!(_loc5_ && _loc3_))
                                          {
                                             if(§§pop())
                                             {
                                                if(!_loc5_)
                                                {
                                                   §§pop();
                                                   if(!(_loc5_ && Boolean(_loc1_)))
                                                   {
                                                      §§goto(addr394);
                                                   }
                                                   §§goto(addr480);
                                                }
                                                §§goto(addr465);
                                             }
                                             §§goto(addr468);
                                          }
                                          §§goto(addr544);
                                       }
                                       §§goto(addr534);
                                    }
                                    §§goto(addr521);
                                 }
                                 §§push(this.buildNowButton);
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr333);
                                 }
                                 §§goto(addr403);
                              }
                              §§pop().showSparkle = §§pop();
                              if(_loc4_)
                              {
                                 §§push(this.buildNowButton);
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                    if(!_loc5_)
                                    {
                                       §§goto(addr354);
                                    }
                                    else
                                    {
                                       §§goto(addr409);
                                    }
                                 }
                                 §§goto(addr394);
                              }
                              §§goto(addr480);
                           }
                           §§push(this.buildNowButton);
                           if(_loc4_ || Boolean(this))
                           {
                              §§goto(addr257);
                           }
                           §§goto(addr430);
                        }
                        §§push(this.buildNowButton);
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr388);
                        }
                        §§goto(addr480);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(!_loc5_)
                        {
                           §§goto(addr194);
                        }
                     }
                     §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§pop().label = §§pop();
                        if(_loc4_ || _loc2_)
                        {
                           §§push(this.buildNowButton);
                           if(_loc4_)
                           {
                              §§push("gui_resources_icons");
                              if(!(_loc5_ && _loc3_))
                              {
                                 §§pop().libNameRight = §§pop();
                                 if(_loc4_)
                                 {
                                    §§goto(addr244);
                                 }
                              }
                              §§goto(addr321);
                           }
                           §§goto(addr421);
                        }
                        §§goto(addr409);
                     }
                     §§goto(addr354);
                  }
                  addr301:
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc5_ && Boolean(_loc1_)))
                     {
                        §§push(this.buildNowButton);
                        if(!(_loc5_ && _loc3_))
                        {
                           §§goto(addr318);
                        }
                        §§goto(addr534);
                     }
                  }
                  else
                  {
                     §§push(this._data);
                  }
                  §§goto(addr412);
               }
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(_loc4_)
               {
                  §§goto(addr301);
               }
            }
            §§goto(addr363);
            §§push(§§pop().state);
         }
         §§push(this.buildNowButton);
         if(!_loc5_)
         {
            §§push("gui_popups_paperPopup");
            if(_loc4_ || _loc3_)
            {
               §§goto(addr117);
            }
            §§goto(addr371);
         }
         §§goto(addr318);
      }
      
      private function setEffects() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:BlueprintImageValueVO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._veryData.consequenceVOList.source;
         for each(_loc1_ in _loc3_)
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(_loc1_.effectType);
               if(_loc4_)
               {
                  if(§§pop() == "")
                  {
                     continue;
                  }
                  if(_loc4_)
                  {
                     §§push(_loc1_.effectType);
                     if(_loc5_ && Boolean(this))
                     {
                     }
                     addr122:
                     if(§§pop() != MainLayerProxy.MOOD)
                     {
                        continue;
                     }
                     addr177:
                     if(!(_loc5_ && _loc3_))
                     {
                        §§push(this.moodIcon);
                        if(!_loc5_)
                        {
                           §§push(_loc1_.visualName);
                           if(!_loc5_)
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc4_ || _loc3_)
                              {
                              }
                           }
                           addr152:
                           §§pop().dynaLibName = §§pop();
                           if(_loc4_)
                           {
                              §§push(this.moodLabel);
                              if(_loc4_)
                              {
                                 §§pop().setStyle("color",_loc1_.valueColor);
                                 if(!(_loc4_ || Boolean(this)))
                                 {
                                    continue;
                                 }
                              }
                              addr179:
                              §§pop().text = _loc1_.textLabel;
                           }
                           continue;
                        }
                        addr150:
                        §§goto(addr152);
                        §§push(_loc1_.visualLibName);
                     }
                     §§goto(addr179);
                     §§push(this.moodLabel);
                  }
                  §§goto(addr150);
                  §§push(this.moodIcon);
               }
               §§push(MainLayerProxy.ENERGY);
               if(!_loc5_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(this.energyIcon);
                        if(!_loc5_)
                        {
                           addr82:
                           §§push(_loc1_.visualName);
                           if(_loc4_)
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(!(_loc5_ && _loc3_))
                              {
                                 §§push(this.energyIcon);
                              }
                           }
                           §§pop().dynaLibName = §§pop();
                           if(_loc4_ || _loc3_)
                           {
                           }
                           this.energyLabel.text = _loc1_.textLabel;
                           if(_loc4_)
                           {
                              continue;
                           }
                        }
                        §§goto(addr82);
                        §§push(_loc1_.visualLibName);
                     }
                  }
                  else
                  {
                     §§goto(addr122);
                     §§push(_loc1_.effectType);
                  }
                  §§goto(addr177);
               }
               §§goto(addr122);
            }
            §§push(this.energyLabel);
            if(_loc4_ || Boolean(_loc2_))
            {
               §§pop().setStyle("color",_loc1_.valueColor);
               if(!_loc4_)
               {
                  continue;
               }
            }
            §§goto(addr82);
         }
      }
      
      private function setTapes() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.effectsComponent);
            if(_loc2_ || _loc2_)
            {
               §§pop().rightTape.setStyle("top",20);
               if(!_loc1_)
               {
                  §§push(this.effectsComponent);
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr50:
                  §§pop().leftTape.setStyle("top",20);
                  if(_loc2_)
                  {
                     addr58:
                     this.effectsComponent.leftTape.setStyle("bottom",20);
                     if(_loc2_ || _loc1_)
                     {
                        §§push(this.outcomeGroup);
                        if(_loc2_)
                        {
                           §§pop().topTape.setStyle("left",40);
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        addr140:
                        §§pop().bottomTape.setStyle("right",60);
                     }
                     §§goto(addr144);
                  }
                  addr111:
                  §§push(this.outcomeGroup);
                  if(_loc2_ || _loc1_)
                  {
                     §§pop().bottomTape.setStyle("left",60);
                     if(_loc2_ || _loc1_)
                     {
                        §§push(this.outcomeGroup);
                     }
                     §§goto(addr144);
                  }
                  §§goto(addr140);
               }
               §§push(this.outcomeGroup);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§pop().topTape.setStyle("right",50);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§goto(addr111);
                  }
                  addr144:
                  return;
               }
               §§goto(addr140);
            }
            §§pop().rightTape.setStyle("bottom",20);
            if(_loc1_)
            {
            }
            §§goto(addr111);
         }
         §§push(this.effectsComponent);
         if(_loc2_)
         {
            §§goto(addr50);
         }
         §§goto(addr58);
      }
      
      private function _ArchitectTemplate_Residential_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 25;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr94);
                  }
                  _loc1_.top = -9;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_LocaLabel1_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         addr94:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.maxWidth = 690;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.maxDisplayedLines = 2;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
                  this.flavorText = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.id = "flavorText";
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr72);
               }
            }
            §§goto(addr105);
         }
         BindingManager.executeBindings(this,"flavorText",this.flavorText);
         addr105:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 240;
            if(_loc2_)
            {
               _loc1_.height = 300;
               if(!_loc3_)
               {
                  _loc1_.left = 4;
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.bottom = 10;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_StickyNoteComponent1_i(),this._ArchitectTemplate_Residential_BuildingCostComponent1_i(),this._ArchitectTemplate_Residential_BuildingConstructionStepsComponent1_i()];
               if(_loc2_ || _loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_)
         {
            _loc1_.width = 226;
            if(_loc3_)
            {
               _loc1_.top = 88;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr67:
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Residential_Array4_c);
               if(!_loc2_)
               {
                  _loc1_.id = "restrictionGroup";
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr128);
            }
            §§goto(addr85);
         }
         _loc1_.height = 120;
         if(_loc3_)
         {
            _loc1_.left = 8;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.visible = false;
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr67);
               }
               §§goto(addr122);
            }
            addr85:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr122);
            }
            this.restrictionGroup = _loc1_;
            if(_loc3_ || _loc2_)
            {
               addr122:
               BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
               §§goto(addr128);
            }
            addr128:
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _ArchitectTemplate_Residential_Array4_c() : Array
      {
         return [this._ArchitectTemplate_Residential_DynamicImageButton1_i(),this._ArchitectTemplate_Residential_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_Residential_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc2_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.right = 0;
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
               if(_loc3_)
               {
               }
            }
            §§goto(addr53);
         }
         addr53:
         _loc1_.id = "restrictionFeatureButton";
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr95);
            }
            §§goto(addr85);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr85:
            this.restrictionFeatureButton = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr95);
         }
         addr95:
         BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
         return _loc1_;
      }
      
      public function __restrictionFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.handleRestrictionFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_Residential_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = 9;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_PostitHeaderComponent1_i(),this._ArchitectTemplate_Residential_HGroup2_c()];
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.id = "restrictionHeader";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.restrictionHeader = _loc1_;
               if(_loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_BriskImageDynaLib1_i(),this._ArchitectTemplate_Residential_LocaLabel2_i()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(_loc3_)
               {
                  _loc1_.id = "restrictionGfx";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  addr74:
                  this.restrictionGfx = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               addr84:
               BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr74);
            }
            §§goto(addr84);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc3_)
            {
               _loc1_.id = "restrictionName";
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr80);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            this.restrictionName = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
         addr80:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.top = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.height = 115;
                  if(!_loc3_)
                  {
                     _loc1_.id = "costComponent";
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr84);
            }
         }
         this.costComponent = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"costComponent",this.costComponent);
         }
         addr84:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_BuildingConstructionStepsComponent1_i() : BuildingConstructionStepsComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BuildingConstructionStepsComponent = new BuildingConstructionStepsComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 130;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.bottom = -10;
                  if(_loc3_)
                  {
                     _loc1_.id = "constructionStepsComponent";
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  addr79:
                  this.constructionStepsComponent = _loc1_;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr89:
               BindingManager.executeBindings(this,"constructionStepsComponent",this.constructionStepsComponent);
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         §§goto(addr89);
      }
      
      private function _ArchitectTemplate_Residential_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.left = 240;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.right = 220;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.height = 300;
                  if(_loc3_)
                  {
                  }
                  addr66:
                  _loc1_.horizontalAlign = "center";
                  if(!_loc3_)
                  {
                     §§goto(addr71);
                  }
               }
               _loc1_.bottom = 15;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "top";
                  if(!_loc3_)
                  {
                     §§goto(addr66);
                  }
                  §§goto(addr71);
               }
            }
            _loc1_.document = this;
            addr71:
            _loc1_.gap = 15;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr97);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_DetailsCenterComponent1_i(),this._ArchitectTemplate_Residential_MultistateButton1_i()];
         if(_loc2_)
         {
            addr97:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _ArchitectTemplate_Residential_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "center";
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr41:
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
                  addr58:
                  this.center = _loc1_;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr68:
                     BindingManager.executeBindings(this,"center",this.center);
                  }
               }
               return _loc1_;
            }
            §§goto(addr68);
         }
         §§goto(addr58);
      }
      
      private function _ArchitectTemplate_Residential_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(_loc2_)
                  {
                  }
               }
               addr69:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
            §§goto(addr74);
         }
         _loc1_.id = "buildNowButton";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr79);
            }
            addr74:
            this.buildNowButton = _loc1_;
            if(_loc3_)
            {
               addr79:
               BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _ArchitectTemplate_Residential_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 230;
            if(_loc2_)
            {
               _loc1_.height = 290;
               if(_loc2_)
               {
                  _loc1_.right = -5;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.bottom = 30;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr79:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr92);
               }
            }
            _loc1_.document = this;
            addr92:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_StickyNoteComponent2_i(),this._ArchitectTemplate_Residential_StickyNoteComponent3_i(),this._ArchitectTemplate_Residential_Group4_c()];
         if(_loc3_)
         {
         }
         §§goto(addr79);
      }
      
      private function _ArchitectTemplate_Residential_StickyNoteComponent2_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 130;
               if(!_loc3_)
               {
                  _loc1_.top = 110;
                  if(_loc2_)
                  {
                     _loc1_.left = 10;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.right = 10;
                        if(_loc2_)
                        {
                           _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Residential_Array9_c);
                           if(_loc2_ || _loc3_)
                           {
                           }
                           §§goto(addr101);
                        }
                     }
                     _loc1_.id = "residentComponent";
                     if(_loc2_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr101);
                  }
               }
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr101:
            this.residentComponent = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr111:
               BindingManager.executeBindings(this,"residentComponent",this.residentComponent);
            }
            return _loc1_;
         }
         §§goto(addr111);
      }
      
      private function _ArchitectTemplate_Residential_Array9_c() : Array
      {
         return [this._ArchitectTemplate_Residential_DynamicImageButton2_i(),this._ArchitectTemplate_Residential_PostitHeaderComponent2_i(),this._ArchitectTemplate_Residential_HGroup3_i()];
      }
      
      private function _ArchitectTemplate_Residential_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "featureInfoButton";
            if(!_loc2_)
            {
               _loc1_.right = 0;
               if(_loc3_)
               {
                  _loc1_.top = -13;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.addEventListener("click",this.__residentFeatureButton_click);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.id = "residentFeatureButton";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                        }
                     }
                     §§goto(addr107);
                  }
                  §§goto(addr91);
               }
            }
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr91:
            this.residentFeatureButton = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"residentFeatureButton",this.residentFeatureButton);
            }
            §§goto(addr107);
         }
         addr107:
         return _loc1_;
      }
      
      public function __residentFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleResidentFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_Residential_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!_loc2_)
         {
            _loc1_.top = 3;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "residentHeader";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr64:
                  this.residentHeader = _loc1_;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr80);
               }
            }
            BindingManager.executeBindings(this,"residentHeader",this.residentHeader);
            addr80:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         §§goto(addr64);
      }
      
      private function _ArchitectTemplate_Residential_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 95;
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.top = 26;
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_HGroup4_i(),this._ArchitectTemplate_Residential_List1_i()];
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               _loc1_.id = "residentInfoGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr108);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr108:
            this.residentInfoGroup = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr118:
               BindingManager.executeBindings(this,"residentInfoGroup",this.residentInfoGroup);
            }
            return _loc1_;
         }
         §§goto(addr118);
      }
      
      private function _ArchitectTemplate_Residential_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_LocaLabel3_i(),this._ArchitectTemplate_Residential_BriskImageDynaLib2_c()];
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "residents";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr88);
            }
         }
         BindingManager.executeBindings(this,"residents",this.residents);
         addr88:
         this.residents = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.text = "230";
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "residentTotaLabel";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         addr62:
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            addr79:
            this.residentTotaLabel = _loc1_;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"residentTotaLabel",this.residentTotaLabel);
         addr95:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "postit_icon_population";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Residential_ClassFactory1_c();
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.setStyle("skinClass",ArchitectResidentListSkin);
               if(_loc2_)
               {
               }
               addr85:
               this.residentList = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr101);
            }
            BindingManager.executeBindings(this,"residentList",this.residentList);
            addr101:
            return _loc1_;
         }
         _loc1_.id = "residentList";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
         }
         §§goto(addr85);
      }
      
      private function _ArchitectTemplate_Residential_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.generator = ResidentItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_StickyNoteComponent3_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr106:
            this.outcomeGroup = _loc1_;
            if(_loc2_ || _loc3_)
            {
               BindingManager.executeBindings(this,"outcomeGroup",this.outcomeGroup);
            }
            §§goto(addr122);
         }
         _loc1_.height = 135;
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.tapeTop = true;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.tapeBottom = true;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr122);
               }
            }
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Residential_Array12_c);
         if(_loc2_)
         {
            _loc1_.id = "outcomeGroup";
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr122);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ && _loc2_)
               {
               }
               addr122:
               return _loc1_;
            }
         }
         §§goto(addr106);
      }
      
      private function _ArchitectTemplate_Residential_Array12_c() : Array
      {
         return [this._ArchitectTemplate_Residential_PostitHeaderComponent3_i(),this._ArchitectTemplate_Residential_HGroup5_c(),this._ArchitectTemplate_Residential_HGroup6_i()];
      }
      
      private function _ArchitectTemplate_Residential_PostitHeaderComponent3_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc3_)
         {
            _loc1_.id = "outcomeHeader";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  addr64:
                  BindingManager.executeBindings(this,"outcomeHeader",this.outcomeHeader);
               }
            }
            this.outcomeHeader = _loc1_;
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.top = 20;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr87);
                  }
               }
            }
            §§goto(addr84);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_LocaLabel4_i(),this._ArchitectTemplate_Residential_BriskImageDynaLib3_c(),this._ArchitectTemplate_Residential_LocaLabel5_i()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr84:
                  _loc1_.document = this;
                  §§goto(addr87);
               }
            }
         }
         addr87:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "residentialCycleText";
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "cycleLabel";
               if(_loc2_)
               {
               }
               §§goto(addr51);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr51:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr68:
                  this.cycleLabel = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr78:
                     BindingManager.executeBindings(this,"cycleLabel",this.cycleLabel);
                  }
               }
               return _loc1_;
            }
            §§goto(addr78);
         }
         §§goto(addr68);
      }
      
      private function _ArchitectTemplate_Residential_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr58);
         }
         _loc1_.dynaBmpSourceName = "layer_clock_mini_icon";
         if(_loc2_ || _loc3_)
         {
            addr58:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  addr68:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _ArchitectTemplate_Residential_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.text = "00:00:00";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.styleName = "residentialCycleText";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "cycleLengthLabel";
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr79:
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr100);
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr79);
         }
         addr89:
         this.cycleLengthLabel = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"cycleLengthLabel",this.cycleLengthLabel);
         }
         addr100:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_HGroup6_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.top = 48;
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr103:
               this.possibleOutcome = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr114);
            }
            BindingManager.executeBindings(this,"possibleOutcome",this.possibleOutcome);
            §§goto(addr114);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_LocaLabel6_i(),this._ArchitectTemplate_Residential_BriskImageDynaLib4_i()];
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "possibleOutcome";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            addr114:
            return _loc1_;
         }
         §§goto(addr103);
      }
      
      private function _ArchitectTemplate_Residential_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "outcomeNeutral";
            if(!_loc3_)
            {
               _loc1_.text = "500 - 1000";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "outputLabel";
                  if(_loc2_)
                  {
                  }
                  addr58:
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     addr63:
                     this.outputLabel = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr74);
               }
            }
            BindingManager.executeBindings(this,"outputLabel",this.outputLabel);
            addr74:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         §§goto(addr63);
      }
      
      private function _ArchitectTemplate_Residential_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_cc_icon";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "outputImage";
                  if(!(_loc3_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  §§goto(addr89);
               }
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr83);
            }
         }
         this.outputImage = _loc1_;
         if(_loc2_)
         {
            addr83:
            BindingManager.executeBindings(this,"outputImage",this.outputImage);
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 230;
            if(_loc2_ || _loc3_)
            {
               _loc1_.top = 206;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.right = 1;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr82:
                  _loc1_.document = this;
               }
               §§goto(addr85);
            }
            §§goto(addr77);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_HGroup7_c(),this._ArchitectTemplate_Residential_DynamicImageButton3_i()];
         if(_loc2_)
         {
            addr77:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr82);
               }
            }
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
            }
            §§goto(addr55);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_StickyNoteComponent4_i()];
            if(!_loc3_)
            {
               addr55:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     addr65:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr65);
      }
      
      private function _ArchitectTemplate_Residential_StickyNoteComponent4_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.height = 120;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.tapeLeft = true;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.tapeRight = true;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Residential_Array17_c);
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        §§goto(addr112);
                     }
                  }
                  _loc1_.id = "effectsComponent";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr112);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr112);
               }
               §§goto(addr107);
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr107:
            this.effectsComponent = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr112);
         }
         addr112:
         BindingManager.executeBindings(this,"effectsComponent",this.effectsComponent);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_Array17_c() : Array
      {
         return [this._ArchitectTemplate_Residential_PostitHeaderComponent4_i(),this._ArchitectTemplate_Residential_HGroup8_c()];
      }
      
      private function _ArchitectTemplate_Residential_PostitHeaderComponent4_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!_loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.id = "effectHeader";
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr54:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr64:
                     this.effectHeader = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr75);
                  }
                  BindingManager.executeBindings(this,"effectHeader",this.effectHeader);
                  addr75:
                  return _loc1_;
               }
            }
         }
         §§goto(addr64);
      }
      
      private function _ArchitectTemplate_Residential_HGroup8_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = 22;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr67);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_HGroup9_i(),this._ArchitectTemplate_Residential_HGroup10_i()];
         if(!_loc3_)
         {
            addr67:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr72:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _ArchitectTemplate_Residential_HGroup9_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 50;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_LocaLabel7_i(),this._ArchitectTemplate_Residential_BriskImageDynaLib5_i()];
                        if(!_loc3_)
                        {
                           _loc1_.id = "moodGroup";
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                        §§goto(addr92);
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr92);
                  }
               }
               BindingManager.executeBindings(this,"moodGroup",this.moodGroup);
               §§goto(addr92);
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr92);
         }
         addr92:
         this.moodGroup = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_LocaLabel7_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc3_)
            {
               _loc1_.text = "0";
               if(_loc3_)
               {
               }
               addr74:
               BindingManager.executeBindings(this,"moodLabel",this.moodLabel);
            }
            _loc1_.id = "moodLabel";
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.moodLabel = _loc1_;
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr74);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "layer_sad_icon";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "moodIcon";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.moodIcon = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr73);
         }
         addr73:
         BindingManager.executeBindings(this,"moodIcon",this.moodIcon);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_HGroup10_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 50;
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._ArchitectTemplate_Residential_LocaLabel8_i(),this._ArchitectTemplate_Residential_BriskImageDynaLib6_i()];
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr108);
                  }
                  addr97:
                  this.energyGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr108);
               }
               addr75:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr87:
                     _loc1_.document = this;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr108);
               }
               §§goto(addr97);
            }
            BindingManager.executeBindings(this,"energyGroup",this.energyGroup);
            addr108:
            return _loc1_;
         }
         _loc1_.id = "energyGroup";
         if(_loc2_)
         {
            §§goto(addr75);
         }
         §§goto(addr87);
      }
      
      private function _ArchitectTemplate_Residential_LocaLabel8_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc3_)
            {
               _loc1_.text = "0";
               if(!_loc2_)
               {
                  _loc1_.id = "energyLabel";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr79);
            }
            addr69:
            this.energyLabel = _loc1_;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr79);
            }
            addr79:
            BindingManager.executeBindings(this,"energyLabel",this.energyLabel);
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _ArchitectTemplate_Residential_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "energy_icon";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr78);
            }
            §§goto(addr63);
         }
         _loc1_.id = "energyIcon";
         if(!(_loc3_ && Boolean(this)))
         {
            addr63:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr78);
            }
            this.energyIcon = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         addr78:
         BindingManager.executeBindings(this,"energyIcon",this.energyIcon);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Residential_DynamicImageButton3_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc2_)
            {
               _loc1_.right = 24;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.top = 15;
                  if(_loc3_)
                  {
                  }
               }
               addr95:
               BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
               §§goto(addr101);
            }
            _loc1_.addEventListener("click",this.__effectFeatureButton_click);
            if(!_loc3_)
            {
               _loc1_.id = "effectFeatureButton";
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr95);
         }
         addr90:
         this.effectFeatureButton = _loc1_;
         if(_loc3_)
         {
         }
         addr101:
         return _loc1_;
      }
      
      public function __effectFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.handleEffectFeatureClick();
         }
      }
      
      public function ___ArchitectTemplate_Residential_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buildNowButton() : MultistateButton
      {
         return this._597326554buildNowButton;
      }
      
      public function set buildNowButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._597326554buildNowButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr51);
         }
         this._597326554buildNowButton = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
               }
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get center() : DetailsCenterComponent
      {
         return this._1364013995center;
      }
      
      public function set center(param1:DetailsCenterComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1364013995center;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1364013995center = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get constructionStepsComponent() : BuildingConstructionStepsComponent
      {
         return this._1976000313constructionStepsComponent;
      }
      
      public function set constructionStepsComponent(param1:BuildingConstructionStepsComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1976000313constructionStepsComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1976000313constructionStepsComponent = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"constructionStepsComponent",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get costComponent() : BuildingCostComponent
      {
         return this._1253508016costComponent;
      }
      
      public function set costComponent(param1:BuildingCostComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1253508016costComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1253508016costComponent = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get cycleLabel() : LocaLabel
      {
         return this._1163225682cycleLabel;
      }
      
      public function set cycleLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1163225682cycleLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1163225682cycleLabel = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cycleLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get cycleLengthLabel() : LocaLabel
      {
         return this._2034685672cycleLengthLabel;
      }
      
      public function set cycleLengthLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2034685672cycleLengthLabel;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2034685672cycleLengthLabel = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cycleLengthLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get effectFeatureButton() : DynamicImageButton
      {
         return this._1768900535effectFeatureButton;
      }
      
      public function set effectFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1768900535effectFeatureButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1768900535effectFeatureButton = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectHeader() : PostitHeaderComponent
      {
         return this._713468034effectHeader;
      }
      
      public function set effectHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._713468034effectHeader;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr51);
         }
         this._713468034effectHeader = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectHeader",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsComponent() : StickyNoteComponent
      {
         return this._911984155effectsComponent;
      }
      
      public function set effectsComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._911984155effectsComponent;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._911984155effectsComponent = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsComponent",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get energyGroup() : HGroup
      {
         return this._1840699177energyGroup;
      }
      
      public function set energyGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1840699177energyGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1840699177energyGroup = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get energyIcon() : BriskImageDynaLib
      {
         return this._1464688417energyIcon;
      }
      
      public function set energyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1464688417energyIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1464688417energyIcon = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyIcon",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get energyLabel() : LocaLabel
      {
         return this._1836601012energyLabel;
      }
      
      public function set energyLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1836601012energyLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1836601012energyLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyLabel",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684755691flavorText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodGroup() : HGroup
      {
         return this._899936824moodGroup;
      }
      
      public function set moodGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._899936824moodGroup;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._899936824moodGroup = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodIcon() : BriskImageDynaLib
      {
         return this._306079728moodIcon;
      }
      
      public function set moodIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._306079728moodIcon;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._306079728moodIcon = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodIcon",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get moodLabel() : LocaLabel
      {
         return this._895838659moodLabel;
      }
      
      public function set moodLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._895838659moodLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._895838659moodLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodLabel",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get outcomeGroup() : StickyNoteComponent
      {
         return this._1419001267outcomeGroup;
      }
      
      public function set outcomeGroup(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1419001267outcomeGroup;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1419001267outcomeGroup = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"outcomeGroup",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get outcomeHeader() : PostitHeaderComponent
      {
         return this._1023176577outcomeHeader;
      }
      
      public function set outcomeHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1023176577outcomeHeader;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1023176577outcomeHeader = param1;
                  if(!_loc4_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"outcomeHeader",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get outputImage() : BriskImageDynaLib
      {
         return this._844949286outputImage;
      }
      
      public function set outputImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._844949286outputImage;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._844949286outputImage = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"outputImage",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get outputLabel() : LocaLabel
      {
         return this._842535309outputLabel;
      }
      
      public function set outputLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._842535309outputLabel;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._842535309outputLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"outputLabel",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get possibleOutcome() : HGroup
      {
         return this._414639265possibleOutcome;
      }
      
      public function set possibleOutcome(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._414639265possibleOutcome;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._414639265possibleOutcome = param1;
                  if(_loc4_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"possibleOutcome",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentComponent() : StickyNoteComponent
      {
         return this._276043379residentComponent;
      }
      
      public function set residentComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._276043379residentComponent;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._276043379residentComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentComponent",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get residentFeatureButton() : DynamicImageButton
      {
         return this._814154328residentFeatureButton;
      }
      
      public function set residentFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._814154328residentFeatureButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentFeatureButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._814154328residentFeatureButton = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentHeader() : PostitHeaderComponent
      {
         return this._1013833725residentHeader;
      }
      
      public function set residentHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1013833725residentHeader;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1013833725residentHeader = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentHeader",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentInfoGroup() : HGroup
      {
         return this._1961678079residentInfoGroup;
      }
      
      public function set residentInfoGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1961678079residentInfoGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1961678079residentInfoGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentInfoGroup",_loc2_,param1));
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentList() : List
      {
         return this._311670258residentList;
      }
      
      public function set residentList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._311670258residentList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._311670258residentList = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentList",_loc2_,param1));
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentTotaLabel() : LocaLabel
      {
         return this._517409340residentTotaLabel;
      }
      
      public function set residentTotaLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._517409340residentTotaLabel;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._517409340residentTotaLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentTotaLabel",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get residents() : HGroup
      {
         return this._2124045603residents;
      }
      
      public function set residents(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2124045603residents;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residents",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._2124045603residents = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionFeatureButton() : DynamicImageButton
      {
         return this._188635812restrictionFeatureButton;
      }
      
      public function set restrictionFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._188635812restrictionFeatureButton;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._188635812restrictionFeatureButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionFeatureButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionGfx() : BriskImageDynaLib
      {
         return this._294445069restrictionGfx;
      }
      
      public function set restrictionGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._294445069restrictionGfx;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._294445069restrictionGfx = param1;
                  if(_loc3_ || Boolean(param1))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionGroup() : StickyNoteComponent
      {
         return this._505777645restrictionGroup;
      }
      
      public function set restrictionGroup(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._505777645restrictionGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._505777645restrictionGroup = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionHeader() : PostitHeaderComponent
      {
         return this._1516951929restrictionHeader;
      }
      
      public function set restrictionHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1516951929restrictionHeader;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1516951929restrictionHeader = param1;
                  if(_loc3_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionName() : LocaLabel
      {
         return this._538066039restrictionName;
      }
      
      public function set restrictionName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._538066039restrictionName;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._538066039restrictionName = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
         addr68:
      }
   }
}

