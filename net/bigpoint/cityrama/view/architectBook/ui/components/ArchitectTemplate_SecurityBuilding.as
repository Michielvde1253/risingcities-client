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
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintImageValueVO;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.CenterItemDataVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.VerifiedBlueprintVo;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.ArchitectSecuritygradeListSkin;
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
   
   public class ArchitectTemplate_SecurityBuilding extends Group
   {
      public static const NAME:String = "ArchitectTemplate_SecurityBuilding";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "ArchitectTemplate_SecurityBuilding";
      }
      
      private var _597326554buildNowButton:MultistateButton;
      
      private var _1364013995center:DetailsCenterComponent;
      
      private var _1976000313constructionStepsComponent:BuildingConstructionStepsComponent;
      
      private var _1253508016costComponent:BuildingCostComponent;
      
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
      
      private var _188635812restrictionFeatureButton:DynamicImageButton;
      
      private var _294445069restrictionGfx:BriskImageDynaLib;
      
      private var _505777645restrictionGroup:StickyNoteComponent;
      
      private var _1516951929restrictionHeader:PostitHeaderComponent;
      
      private var _538066039restrictionName:LocaLabel;
      
      private var _224099944securityFeatureButton:DynamicImageButton;
      
      private var _1027222035securityHeader:PostitHeaderComponent;
      
      private var _807992318securityList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintVo;
      
      private var _veryData:VerifiedBlueprintVo;
      
      public function ArchitectTemplate_SecurityBuilding()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               addr57:
               this.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_HGroup1_c(),this._ArchitectTemplate_SecurityBuilding_Group2_c(),this._ArchitectTemplate_SecurityBuilding_VGroup2_c(),this._ArchitectTemplate_SecurityBuilding_Group3_c()];
               if(!(_loc2_ && _loc1_))
               {
                  this.addEventListener("creationComplete",this.___ArchitectTemplate_SecurityBuilding_Group1_creationComplete);
               }
               §§goto(addr80);
            }
            this.percentWidth = 100;
            if(_loc1_)
            {
            }
            addr80:
            return;
         }
         this.percentHeight = 100;
         if(_loc1_)
         {
         }
         §§goto(addr57);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            this.effectHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            §§goto(addr131);
         }
         this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr81);
         }
         addr131:
         if(_loc4_)
         {
            this.securityHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.securitygrade");
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(this.buildNowButton);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
                  if(_loc3_)
                  {
                  }
               }
               addr83:
               §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
               if(!(_loc3_ && _loc3_))
               {
                  this.restrictionFeatureButton.visible = this.restrictionFeatureButton.includeInLayout = false;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.setupCenter();
                     if(!(_loc3_ && _loc3_))
                     {
                        this.updateAll();
                     }
                  }
               }
            }
            addr81:
            §§goto(addr83);
            §§push(this.buildNowButton);
         }
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            dispatchEvent(new Event("effectFeatureClick"));
         }
      }
      
      private function handleSecuritygradeFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event("securitygradeFeatureClick"));
         }
      }
      
      private function handleBuildClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            dispatchEvent(new Event("buildNow"));
         }
      }
      
      private function handleRestrictionFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            dispatchEvent(new Event("restrictionFeatureClick"));
         }
      }
      
      public function setData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._data = param1.bluePrintVO;
            if(!(_loc2_ && _loc2_))
            {
               this._veryData = param1;
               if(_loc2_)
               {
               }
               §§goto(addr46);
            }
         }
         invalidateProperties();
         addr46:
      }
      
      private function updateAll() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.flavorText);
            §§push(LocaUtils);
            §§push("rcl.playfielditems.shortdescription");
            §§push("rcl.playfielditems.shortdescription.");
            if(_loc2_)
            {
               §§push(§§pop() + this._data.configObj.localeId);
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(!_loc1_)
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(_loc2_)
               {
                  if(§§pop() != "")
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§push(this.restrictionGfx);
                        if(_loc2_ || _loc2_)
                        {
                           §§push(this._veryData);
                           if(_loc2_ || _loc2_)
                           {
                              §§push(§§pop().buildableLandVO);
                              if(_loc2_)
                              {
                                 §§push(§§pop().visualLibName);
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    addr217:
                                    if(!(_loc1_ && _loc1_))
                                    {
                                       §§push(this.restrictionGfx);
                                       if(!_loc1_)
                                       {
                                          §§push(this._veryData);
                                          if(_loc1_)
                                          {
                                          }
                                          addr115:
                                          §§push(§§pop().buildableLandVO);
                                       }
                                    }
                                    §§push(this.costComponent);
                                    if(!_loc1_)
                                    {
                                       §§push("noCosts");
                                       if(_loc2_ || _loc1_)
                                       {
                                          §§pop().currentState = §§pop();
                                          if(!_loc1_)
                                          {
                                             §§goto(addr345);
                                          }
                                          addr297:
                                       }
                                       §§pop().currentState = §§pop();
                                       if(!(_loc1_ && _loc2_))
                                       {
                                          addr260:
                                          this.costComponent.setData(this._veryData.costVOList);
                                          addr258:
                                          if(!(_loc1_ && Boolean(this)))
                                          {
                                             addr271:
                                             addr273:
                                             addr274:
                                             if(!this._data.hasConstructionSteps)
                                             {
                                                if(!(_loc1_ && Boolean(this)))
                                                {
                                                   addr282:
                                                   §§push(this.constructionStepsComponent);
                                                   if(_loc2_)
                                                   {
                                                      §§push("noSteps");
                                                      if(!_loc1_)
                                                      {
                                                         §§pop().currentState = §§pop();
                                                         if(_loc2_ || _loc2_)
                                                         {
                                                         }
                                                         addr343:
                                                         this.setTooltips();
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr302:
                                                      §§push("hasSteps");
                                                   }
                                                   §§pop().currentState = §§pop();
                                                   if(_loc1_ && Boolean(this))
                                                   {
                                                   }
                                                }
                                                §§goto(addr297);
                                             }
                                             else
                                             {
                                                §§push(this.constructionStepsComponent);
                                                if(!_loc1_)
                                                {
                                                   §§goto(addr302);
                                                }
                                             }
                                             §§pop().setData(this._veryData.materialVOList);
                                             addr313:
                                             if(_loc1_)
                                             {
                                             }
                                             §§goto(addr343);
                                          }
                                          §§goto(addr313);
                                          §§push(this.constructionStepsComponent);
                                       }
                                       §§goto(addr345);
                                    }
                                    §§pop().invalidateProperties();
                                    if(!(_loc1_ && _loc2_))
                                    {
                                       §§goto(addr271);
                                    }
                                    §§goto(addr282);
                                 }
                                 §§goto(addr117);
                              }
                              addr116:
                              addr117:
                              §§pop().toolTip = §§pop();
                              if(_loc2_)
                              {
                              }
                              addr345:
                              §§push(this.costComponent);
                              if(!_loc2_)
                              {
                                 addr249:
                                 §§push("hasCosts");
                              }
                              return;
                              §§push(§§pop().toolTip);
                           }
                           §§push(§§pop().buildableLandVO);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§push(§§pop().visualName);
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc1_)
                                 {
                                 }
                              }
                              §§goto(addr117);
                           }
                           §§goto(addr116);
                        }
                        addr113:
                        §§goto(addr115);
                        §§push(this._veryData);
                     }
                     this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                     if(!_loc1_)
                     {
                        §§push(this.restrictionGroup);
                        if(_loc2_ || _loc1_)
                        {
                           §§push(true);
                           if(_loc2_ || _loc1_)
                           {
                              §§pop().visible = §§pop();
                              if(_loc2_)
                              {
                                 addr156:
                                 §§push(this._data);
                                 if(!(_loc1_ && Boolean(this)))
                                 {
                                    §§push(§§pop().state);
                                    if(_loc2_)
                                    {
                                       §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                       if(_loc2_)
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(!(_loc1_ && Boolean(this)))
                                          {
                                             if(!§§pop())
                                             {
                                                if(!(_loc1_ && Boolean(this)))
                                                {
                                                   §§pop();
                                                   if(_loc2_)
                                                   {
                                                      §§push(this._data);
                                                      if(_loc1_)
                                                      {
                                                      }
                                                      §§goto(addr273);
                                                   }
                                                }
                                             }
                                             addr209:
                                             if(§§pop())
                                             {
                                                if(_loc2_ || _loc1_)
                                                {
                                                   §§goto(addr217);
                                                }
                                             }
                                             else
                                             {
                                                §§push(this.costComponent);
                                                if(!_loc1_)
                                                {
                                                   §§goto(addr249);
                                                }
                                             }
                                             §§goto(addr260);
                                          }
                                          §§goto(addr274);
                                       }
                                       addr206:
                                       §§push(§§pop() == §§pop());
                                       if(!_loc1_)
                                       {
                                          §§goto(addr209);
                                       }
                                       §§goto(addr271);
                                    }
                                 }
                                 §§push(§§pop().state);
                              }
                              §§goto(addr258);
                           }
                           addr335:
                           this.securityList.dataProvider = this._veryData.securityVoList;
                           if(_loc2_)
                           {
                              §§goto(addr343);
                           }
                           §§goto(addr345);
                        }
                        addr153:
                        §§pop().visible = §§pop();
                        if(!_loc1_)
                        {
                           §§goto(addr156);
                        }
                        §§goto(addr335);
                     }
                     §§goto(addr297);
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr153);
                  §§push(false);
               }
               §§goto(addr206);
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
            }
            §§goto(addr113);
            §§push(this.restrictionGfx);
         }
         this.setEffects();
         if(_loc2_ || _loc1_)
         {
            §§goto(addr335);
         }
         §§goto(addr345);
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
            if(!(_loc5_ && Boolean(this)))
            {
               §§push(_loc1_.effectType);
               if(_loc4_)
               {
                  if(§§pop() == "")
                  {
                     continue;
                  }
                  if(_loc4_ || _loc3_)
                  {
                     §§push(_loc1_.effectType);
                     if(_loc5_)
                     {
                     }
                     addr137:
                     if(§§pop() != MainLayerProxy.MOOD)
                     {
                        continue;
                     }
                     if(!(_loc4_ || _loc3_))
                     {
                        continue;
                     }
                     §§push(this.moodIcon);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        §§push(_loc1_.visualName);
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           addr202:
                           if(!(_loc5_ && Boolean(_loc1_)))
                           {
                              addr173:
                              §§push(this.moodIcon);
                           }
                           this.moodLabel.text = _loc1_.textLabel;
                           continue;
                        }
                        addr177:
                        §§pop().dynaLibName = §§pop();
                        if(_loc5_)
                        {
                           continue;
                        }
                        §§push(this.moodLabel);
                        if(!(_loc5_ && Boolean(_loc1_)))
                        {
                           §§pop().setStyle("color",_loc1_.valueColor);
                           if(_loc5_)
                           {
                              continue;
                           }
                        }
                        §§goto(addr202);
                     }
                     addr175:
                     §§goto(addr177);
                     §§push(_loc1_.visualLibName);
                  }
               }
               §§push(MainLayerProxy.ENERGY);
               if(!(_loc5_ && Boolean(this)))
               {
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc5_ && _loc3_))
                     {
                        §§push(this.energyIcon);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(_loc1_.visualName);
                           if(!(_loc5_ && _loc3_))
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc5_)
                              {
                              }
                              addr112:
                              §§push(this.energyLabel);
                              if(!(_loc5_ && _loc3_))
                              {
                                 §§pop().setStyle("color",_loc1_.valueColor);
                                 addr134:
                                 if(_loc4_)
                                 {
                                    §§push(this.energyLabel);
                                 }
                                 continue;
                              }
                              §§pop().text = _loc1_.textLabel;
                              if(!_loc4_)
                              {
                                 continue;
                              }
                              §§goto(addr134);
                           }
                           addr104:
                           §§pop().dynaLibName = §§pop();
                           if(!(_loc4_ || Boolean(_loc2_)))
                           {
                              continue;
                           }
                           §§goto(addr112);
                        }
                        addr102:
                        §§goto(addr104);
                        §§push(_loc1_.visualLibName);
                     }
                     else
                     {
                        §§goto(addr173);
                     }
                  }
                  else
                  {
                     §§goto(addr137);
                     §§push(_loc1_.effectType);
                  }
                  §§goto(addr175);
               }
               §§goto(addr137);
            }
            §§goto(addr102);
            §§push(this.energyIcon);
         }
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._veryData = param1;
            if(_loc2_)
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowLeft"));
         if(_loc4_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight"));
         if(_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc4_)
         {
            §§push(this.center);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push("tooltipLeftScroll");
               if(!_loc3_)
               {
                  §§push(_loc1_);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     §§goto(addr194);
                  }
                  §§goto(addr69);
               }
               addr68:
               addr69:
               §§pop().setStyle(§§pop(),§§pop());
               if(_loc4_)
               {
                  this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
                  if(_loc4_)
                  {
                     this.energyGroup.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.energy");
                     if(_loc4_ || _loc2_)
                     {
                        this.moodGroup.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.mood");
                        if(_loc3_)
                        {
                        }
                     }
                     §§push(this._data);
                     if(!_loc3_)
                     {
                        §§push(§§pop().permissionBuyable);
                        if(!_loc3_)
                        {
                           §§push(§§pop());
                           if(!_loc3_)
                           {
                              if(§§pop())
                              {
                                 if(_loc4_ || Boolean(this))
                                 {
                                 }
                              }
                              addr149:
                              if(§§pop())
                              {
                                 if(_loc3_)
                                 {
                                 }
                                 addr187:
                                 this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
                              }
                           }
                           §§pop();
                           if(!(_loc3_ && _loc2_))
                           {
                              §§push(this._data);
                           }
                           §§goto(addr187);
                        }
                        addr148:
                        §§goto(addr149);
                        §§push(!§§pop());
                     }
                     §§push(§§pop().locked);
                     if(_loc4_ || _loc3_)
                     {
                        §§goto(addr148);
                     }
                     §§goto(addr149);
                  }
               }
               addr194:
               if(!(_loc3_ && _loc2_))
               {
                  §§push(this.center);
               }
               return;
               §§push(_loc2_);
            }
            §§goto(addr68);
            §§push("tooltipRightScroll");
         }
         this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
         if(!(_loc3_ && Boolean(this)))
         {
            this.securityFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.securityRanges");
            if(_loc4_ || _loc2_)
            {
            }
            §§goto(addr194);
         }
         §§goto(addr187);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(!_loc1_)
            {
               this.setupCenter();
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr42);
            }
            §§goto(addr40);
         }
         this.setTooltips();
         if(!_loc1_)
         {
            addr40:
            this.updateAll();
            §§goto(addr42);
         }
         addr42:
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            §§push(this._data);
            if(_loc4_)
            {
               §§push(§§pop().state);
               if(_loc4_)
               {
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(!(_loc5_ && _loc3_))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc4_)
                        {
                           §§push(this.buildNowButton);
                           if(_loc4_ || _loc1_)
                           {
                              §§push(true);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§pop().enabled = §§pop();
                                 if(!_loc5_)
                                 {
                                    §§push(this.buildNowButton);
                                    if(!(_loc5_ && _loc2_))
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(!(_loc5_ && Boolean(this)))
                                       {
                                          §§pop().label = §§pop();
                                          if(_loc4_ || _loc3_)
                                          {
                                             §§push(this.buildNowButton);
                                             if(!_loc5_)
                                             {
                                                §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                                if(!_loc5_)
                                                {
                                                   §§pop().toolTip = §§pop();
                                                   if(!(_loc5_ && _loc3_))
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(_loc4_ || _loc1_)
                                                      {
                                                         §§push("button_icon_build");
                                                         if(!_loc5_)
                                                         {
                                                            §§pop().imageNameLeft = §§pop();
                                                            if(!_loc5_)
                                                            {
                                                               §§push(this.buildNowButton);
                                                               if(!_loc5_)
                                                               {
                                                                  §§push("gui_popups_paperPopup");
                                                                  if(!_loc5_)
                                                                  {
                                                                     §§pop().libNameLeft = §§pop();
                                                                     if(!(_loc5_ && _loc3_))
                                                                     {
                                                                        §§push(this.buildNowButton);
                                                                        if(!(_loc5_ && _loc2_))
                                                                        {
                                                                           §§push(this.buildNowButton);
                                                                           if(_loc4_)
                                                                           {
                                                                              §§push("");
                                                                              if(!(_loc5_ && _loc1_))
                                                                              {
                                                                                 addr265:
                                                                                 §§push(§§pop());
                                                                                 if(!(_loc5_ && Boolean(this)))
                                                                                 {
                                                                                    var _loc3_:* = §§pop();
                                                                                    if(!(_loc5_ && _loc1_))
                                                                                    {
                                                                                       §§pop().libNameRight = §§pop();
                                                                                       addr267:
                                                                                       if(!(_loc5_ && _loc1_))
                                                                                       {
                                                                                          §§push(_loc3_);
                                                                                          if(_loc4_)
                                                                                          {
                                                                                             if(_loc4_ || _loc3_)
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                          addr538:
                                                                                          §§push(§§pop() == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                                                          if(_loc4_ || Boolean(this))
                                                                                          {
                                                                                             addr548:
                                                                                             §§push(!§§pop());
                                                                                          }
                                                                                       }
                                                                                       if(_loc4_)
                                                                                       {
                                                                                          §§pop().imageNameLeft = §§pop();
                                                                                          if(!_loc5_)
                                                                                          {
                                                                                             §§push(this._data);
                                                                                             if(_loc4_)
                                                                                             {
                                                                                                §§push(§§pop().state);
                                                                                                if(_loc4_ || _loc3_)
                                                                                                {
                                                                                                   §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
                                                                                                   if(!(_loc5_ && Boolean(this)))
                                                                                                   {
                                                                                                      if(§§pop() == §§pop())
                                                                                                      {
                                                                                                         if(_loc5_)
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         §§push(this._data);
                                                                                                      }
                                                                                                      addr407:
                                                                                                      §§push(this.buildNowButton);
                                                                                                      if(_loc4_ || _loc2_)
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr389:
                                                                                          §§push(this.buildNowButton);
                                                                                          if(_loc5_)
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr538);
                                                                                    }
                                                                                    addr266:
                                                                                    §§goto(addr267);
                                                                                    §§push(_loc3_);
                                                                                 }
                                                                                 §§pop().libNameLeft = §§pop();
                                                                                 §§goto(addr266);
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr263:
                                                                                 §§push(§§pop());
                                                                              }
                                                                              _loc3_ = §§pop();
                                                                              §§goto(addr265);
                                                                           }
                                                                           addr516:
                                                                           §§push(Boolean(§§pop().enabled));
                                                                           if(!(_loc5_ && _loc2_))
                                                                           {
                                                                              addr525:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(!(_loc5_ && _loc3_))
                                                                                 {
                                                                                    addr534:
                                                                                    §§pop();
                                                                                    addr535:
                                                                                    §§goto(addr538);
                                                                                    §§push(this._data.state);
                                                                                 }
                                                                                 §§goto(addr548);
                                                                              }
                                                                           }
                                                                        }
                                                                        addr393:
                                                                        §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                                                        if(!(_loc5_ && _loc1_))
                                                                        {
                                                                           addr404:
                                                                           §§pop().toolTip = §§pop();
                                                                           if(!_loc5_)
                                                                           {
                                                                              §§goto(addr407);
                                                                           }
                                                                        }
                                                                        §§goto(addr538);
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     addr246:
                                                                     §§pop().libNameRight = §§pop();
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§push(this.buildNowButton);
                                                                        if(!_loc5_)
                                                                        {
                                                                           addr425:
                                                                           §§push(this.buildNowButton);
                                                                           if(!(_loc5_ && _loc3_))
                                                                           {
                                                                              §§goto(addr263);
                                                                              §§push("");
                                                                           }
                                                                           §§push(Boolean(§§pop().enabled));
                                                                           if(!_loc5_)
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(!(_loc5_ && Boolean(this)))
                                                                              {
                                                                                 if(§§pop())
                                                                                 {
                                                                                    if(_loc4_)
                                                                                    {
                                                                                       §§pop();
                                                                                       if(_loc4_ || _loc3_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 addr473:
                                                                                 §§pop().enabled = §§pop();
                                                                                 if(_loc5_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              addr503:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    addr506:
                                                                                    §§pop();
                                                                                    if(!(_loc5_ && _loc1_))
                                                                                    {
                                                                                       addr514:
                                                                                       §§goto(addr516);
                                                                                       §§push(this.buildNowButton);
                                                                                    }
                                                                                    §§goto(addr535);
                                                                                 }
                                                                                 §§goto(addr534);
                                                                              }
                                                                           }
                                                                           §§goto(addr525);
                                                                        }
                                                                        addr383:
                                                                        §§push(false);
                                                                        if(!_loc5_)
                                                                        {
                                                                           §§pop().showSparkle = §§pop();
                                                                           if(!_loc5_)
                                                                           {
                                                                              §§goto(addr389);
                                                                           }
                                                                        }
                                                                        §§push(§§pop());
                                                                        if(_loc4_)
                                                                        {
                                                                           §§goto(addr503);
                                                                        }
                                                                        §§goto(addr525);
                                                                     }
                                                                  }
                                                                  addr319:
                                                                  §§push(this.buildNowButton);
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                                  §§goto(addr393);
                                                               }
                                                               addr416:
                                                               §§push(this.buildNowButton);
                                                               if(!(_loc5_ && _loc2_))
                                                               {
                                                                  §§goto(addr425);
                                                               }
                                                               §§goto(addr516);
                                                            }
                                                            §§push(this.buildNowButton);
                                                            if(_loc4_)
                                                            {
                                                            }
                                                            §§goto(addr383);
                                                         }
                                                         addr371:
                                                         §§pop().imageNameRight = §§pop();
                                                         if(_loc4_)
                                                         {
                                                            addr374:
                                                            §§push(this.buildNowButton);
                                                            if(_loc4_ || Boolean(this))
                                                            {
                                                               §§goto(addr383);
                                                            }
                                                            §§goto(addr416);
                                                         }
                                                      }
                                                      §§push(true);
                                                      if(_loc4_ || _loc2_)
                                                      {
                                                         §§pop().showSparkle = §§pop();
                                                         if(!_loc5_)
                                                         {
                                                            addr334:
                                                            §§push(this.buildNowButton);
                                                            if(_loc4_ || Boolean(this))
                                                            {
                                                               §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                                               if(_loc5_)
                                                               {
                                                                  §§goto(addr404);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr383);
                                                            }
                                                         }
                                                         addr352:
                                                         §§goto(addr407);
                                                      }
                                                      §§goto(addr383);
                                                   }
                                                }
                                                §§pop().imageNameRight = §§pop();
                                                if(_loc5_ && _loc1_)
                                                {
                                                   §§goto(addr352);
                                                }
                                                §§goto(addr407);
                                             }
                                             §§push(this._data);
                                             if(_loc4_ || _loc2_)
                                             {
                                                §§push(§§pop().locked);
                                                if(_loc5_ && _loc1_)
                                                {
                                                }
                                                §§goto(addr506);
                                             }
                                             addr489:
                                             §§push(§§pop().userCanAfford);
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§push(!§§pop());
                                                if(_loc4_)
                                                {
                                                   §§goto(addr383);
                                                }
                                             }
                                             §§goto(addr534);
                                          }
                                          addr476:
                                          §§push(this.buildNowButton);
                                          if(_loc4_ || _loc3_)
                                          {
                                          }
                                          §§goto(addr514);
                                       }
                                       §§pop().toolTip = §§pop();
                                       if(_loc4_)
                                       {
                                          §§goto(addr352);
                                       }
                                       §§goto(addr476);
                                    }
                                    else
                                    {
                                       addr199:
                                       §§push(true);
                                       if(_loc4_)
                                       {
                                          §§pop().enabled = §§pop();
                                          if(_loc5_)
                                          {
                                          }
                                          §§goto(addr407);
                                       }
                                    }
                                    §§pop().showPlus = §§pop();
                                 }
                                 var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                 var _loc2_:* = false;
                                 if(!_loc5_)
                                 {
                                    §§push(this._data);
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§push(§§pop().permissionBuyable);
                                       if(_loc4_)
                                       {
                                          §§goto(addr596);
                                       }
                                       addr593:
                                       _loc2_ = §§pop();
                                       if(!_loc5_)
                                       {
                                          §§goto(addr596);
                                       }
                                    }
                                    if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                    {
                                       if(!_loc5_)
                                       {
                                          §§goto(addr593);
                                          §§push(true);
                                       }
                                    }
                                    §§goto(addr596);
                                 }
                                 this.center.data = _loc1_;
                                 addr596:
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                       §§push(this._data);
                                    }
                                 }
                                 _loc1_.blueprintVO = this._data;
                                 if(_loc4_)
                                 {
                                 }
                                 return;
                              }
                              §§push(!§§pop());
                              if(!(_loc5_ && Boolean(_loc1_)))
                              {
                                 §§goto(addr473);
                              }
                              §§goto(addr548);
                           }
                           §§push("dd_button_icon");
                           if(_loc4_)
                           {
                              §§pop().imageNameRight = §§pop();
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§goto(addr319);
                              }
                              else
                              {
                                 §§goto(addr374);
                              }
                           }
                           else
                           {
                              §§goto(addr371);
                           }
                           §§goto(addr476);
                        }
                        addr361:
                        §§push(this.buildNowButton);
                        if(!(_loc5_ && _loc3_))
                        {
                           §§goto(addr371);
                           §§push("layer_cc_icon");
                        }
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(!_loc5_)
                        {
                           §§goto(addr199);
                        }
                     }
                     §§push(this._data);
                     if(_loc4_)
                     {
                        §§goto(addr489);
                     }
                     §§goto(addr534);
                  }
                  addr358:
                  if(§§pop() == §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§goto(addr361);
                     }
                     §§goto(addr476);
                  }
                  §§goto(addr407);
               }
               addr356:
               §§goto(addr358);
               §§push(BlueprintVo.STATE_PERMISSION_AVAILABLE);
            }
            §§goto(addr356);
            §§push(§§pop().state);
         }
         §§push(this.buildNowButton);
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
            if(_loc4_ || _loc3_)
            {
               §§pop().label = §§pop();
               if(_loc4_)
               {
                  §§push(this.buildNowButton);
                  if(_loc4_ || Boolean(this))
                  {
                     §§push("gui_resources_icons");
                     if(!(_loc5_ && _loc3_))
                     {
                        §§goto(addr246);
                     }
                     §§goto(addr371);
                  }
               }
               §§goto(addr334);
            }
            §§goto(addr538);
         }
         §§goto(addr383);
      }
      
      private function _ArchitectTemplate_SecurityBuilding_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 25;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.top = -9;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr95:
                  _loc1_.document = this;
               }
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_LocaLabel1_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr95);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxWidth = 690;
            if(_loc3_ || _loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc2_)
                  {
                  }
               }
               addr57:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr74);
         }
         _loc1_.id = "flavorText";
         if(_loc3_)
         {
            §§goto(addr57);
         }
         addr74:
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         addr79:
         this.flavorText = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"flavorText",this.flavorText);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 240;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 300;
               if(_loc3_)
               {
               }
            }
            _loc1_.left = 4;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.bottom = 10;
               if(_loc2_)
               {
               }
            }
            addr89:
            _loc1_.document = this;
            §§goto(addr92);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_StickyNoteComponent1_i(),this._ArchitectTemplate_SecurityBuilding_BuildingCostComponent1_i(),this._ArchitectTemplate_SecurityBuilding_BuildingConstructionStepsComponent1_i()];
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            addr92:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _ArchitectTemplate_SecurityBuilding_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 226;
            if(!_loc3_)
            {
               _loc1_.top = 88;
               if(_loc2_)
               {
               }
               §§goto(addr61);
            }
         }
         _loc1_.height = 120;
         if(_loc2_ || _loc2_)
         {
            _loc1_.left = 8;
            if(!(_loc3_ && _loc3_))
            {
               addr61:
               _loc1_.visible = false;
               if(_loc2_)
               {
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_SecurityBuilding_Array4_c);
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "restrictionGroup";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr111);
                  }
                  addr94:
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr111);
                  }
                  §§goto(addr121);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr94);
                  }
                  §§goto(addr121);
               }
               §§goto(addr111);
            }
            §§goto(addr94);
         }
         addr111:
         this.restrictionGroup = _loc1_;
         if(_loc2_ || _loc2_)
         {
            addr121:
            BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_Array4_c() : Array
      {
         return [this._ArchitectTemplate_SecurityBuilding_DynamicImageButton1_i(),this._ArchitectTemplate_SecurityBuilding_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_SecurityBuilding_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!_loc3_)
            {
               _loc1_.right = 0;
               if(!_loc3_)
               {
                  _loc1_.top = 0;
                  if(_loc2_)
                  {
                     _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "restrictionFeatureButton";
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr85);
               }
               addr75:
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            addr80:
            this.restrictionFeatureButton = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr75);
            }
            addr85:
            BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
            return _loc1_;
         }
         §§goto(addr80);
      }
      
      public function __restrictionFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleRestrictionFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_SecurityBuilding_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr73);
         }
         _loc1_.top = 9;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_PostitHeaderComponent1_i(),this._ArchitectTemplate_SecurityBuilding_HGroup2_c()];
            if(!(_loc2_ && _loc3_))
            {
               addr73:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     addr83:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr83);
      }
      
      private function _ArchitectTemplate_SecurityBuilding_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc2_)
         {
            _loc1_.id = "restrictionHeader";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr74);
               }
               §§goto(addr58);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               addr58:
               this.restrictionHeader = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr74);
         }
         BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
         addr74:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_BriskImageDynaLib1_i(),this._ArchitectTemplate_SecurityBuilding_LocaLabel2_i()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr70);
               }
               §§goto(addr67);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr67:
               _loc1_.document = this;
               §§goto(addr70);
            }
         }
         addr70:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(!_loc2_)
               {
                  _loc1_.id = "restrictionGfx";
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  this.restrictionGfx = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr75);
            }
         }
         BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
         addr75:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.id = "restrictionName";
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr73);
               }
            }
         }
         this.restrictionName = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            addr73:
            BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
            §§goto(addr79);
         }
         addr79:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.top = 0;
               if(!_loc3_)
               {
                  _loc1_.height = 115;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.id = "costComponent";
                     if(_loc2_ || Boolean(this))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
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
               §§goto(addr89);
            }
            this.costComponent = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"costComponent",this.costComponent);
         addr89:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_BuildingConstructionStepsComponent1_i() : BuildingConstructionStepsComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BuildingConstructionStepsComponent = new BuildingConstructionStepsComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr84);
         }
         _loc1_.height = 130;
         if(_loc3_ || _loc3_)
         {
            _loc1_.bottom = -10;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "constructionStepsComponent";
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr89);
                  }
               }
            }
            §§goto(addr84);
         }
         addr84:
         this.constructionStepsComponent = _loc1_;
         if(!_loc2_)
         {
            addr89:
            BindingManager.executeBindings(this,"constructionStepsComponent",this.constructionStepsComponent);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.left = 240;
            if(!_loc2_)
            {
               _loc1_.right = 220;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.height = 300;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr116);
               }
               _loc1_.bottom = 15;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.verticalAlign = "top";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr116);
               }
               §§goto(addr103);
            }
            §§goto(addr94);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 15;
            if(_loc3_)
            {
            }
            §§goto(addr113);
         }
         addr94:
         _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_DetailsCenterComponent1_i(),this._ArchitectTemplate_SecurityBuilding_MultistateButton1_i()];
         if(!_loc2_)
         {
            addr103:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr113:
                  _loc1_.document = this;
               }
            }
            §§goto(addr116);
         }
         addr116:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(_loc3_)
         {
            _loc1_.id = "center";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr64);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr64);
         }
         this.center = _loc1_;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr64);
         }
         addr64:
         BindingManager.executeBindings(this,"center",this.center);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 204;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(_loc3_)
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.id = "buildNowButton";
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr84);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
         addr84:
         this.buildNowButton = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 220;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 300;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.right = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr93);
               }
            }
            _loc1_.bottom = 5;
            if(_loc3_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_StickyNoteComponent2_c(),this._ArchitectTemplate_SecurityBuilding_Group4_c()];
         if(!(_loc2_ && Boolean(this)))
         {
            addr88:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr93);
               }
            }
            §§goto(addr93);
         }
         addr93:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_)
         {
            _loc1_.width = 230;
            if(_loc2_)
            {
               _loc1_.right = -4;
               if(_loc2_)
               {
                  _loc1_.top = -5;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.height = 200;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.tapeTop = true;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_SecurityBuilding_Array9_c);
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr99);
               }
            }
            §§goto(addr96);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               addr96:
               _loc1_.document = this;
               §§goto(addr99);
            }
         }
         addr99:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_Array9_c() : Array
      {
         return [this._ArchitectTemplate_SecurityBuilding_VGroup3_c(),this._ArchitectTemplate_SecurityBuilding_DynamicImageButton2_i()];
      }
      
      private function _ArchitectTemplate_SecurityBuilding_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.gap = 8;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr103);
               }
               §§goto(addr84);
            }
            _loc1_.paddingTop = 3;
            if(!_loc2_)
            {
               addr84:
               _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_PostitHeaderComponent2_i(),this._ArchitectTemplate_SecurityBuilding_List1_i()];
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr103);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr103);
            }
         }
         addr103:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc3_)
         {
            _loc1_.id = "securityHeader";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr49:
               this.securityHeader = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"securityHeader",this.securityHeader);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr49);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.itemRenderer = this._ArchitectTemplate_SecurityBuilding_ClassFactory1_c();
                  if(!_loc3_)
                  {
                     _loc1_.setStyle("skinClass",ArchitectSecuritygradeListSkin);
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr78);
                  }
                  _loc1_.id = "securityList";
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           addr78:
                           _loc1_.document = this;
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           §§goto(addr105);
                        }
                     }
                  }
               }
            }
         }
         this.securityList = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            addr105:
            BindingManager.executeBindings(this,"securityList",this.securityList);
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _ArchitectTemplate_SecurityBuilding_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_ || _loc3_)
         {
            _loc1_.generator = ArchitectSecuritygradeRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(!_loc3_)
               {
                  _loc1_.top = -10;
                  if(!_loc3_)
                  {
                     _loc1_.addEventListener("click",this.__securityFeatureButton_click);
                     if(_loc3_)
                     {
                     }
                  }
                  addr80:
                  this.securityFeatureButton = _loc1_;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr96);
               }
               §§goto(addr90);
            }
         }
         _loc1_.id = "securityFeatureButton";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr80);
         }
         addr90:
         BindingManager.executeBindings(this,"securityFeatureButton",this.securityFeatureButton);
         addr96:
         return _loc1_;
      }
      
      public function __securityFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleSecuritygradeFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_SecurityBuilding_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 235;
            if(!_loc3_)
            {
               _loc1_.bottom = 0;
               if(!_loc3_)
               {
                  _loc1_.right = -2;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_HGroup3_c(),this._ArchitectTemplate_SecurityBuilding_DynamicImageButton3_i()];
                     if(_loc3_)
                     {
                     }
                     §§goto(addr75);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr75);
               }
            }
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_StickyNoteComponent3_i()];
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr64);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         _loc1_.document = this;
         addr64:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_StickyNoteComponent3_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.height = 120;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && _loc3_)
               {
               }
               addr92:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr97:
                  this.effectsComponent = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               BindingManager.executeBindings(this,"effectsComponent",this.effectsComponent);
            }
            _loc1_.tapeLeft = true;
            if(_loc3_)
            {
               _loc1_.tapeRight = true;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_SecurityBuilding_Array13_c);
                  if(_loc3_)
                  {
                     _loc1_.id = "effectsComponent";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     §§goto(addr97);
                  }
               }
            }
            §§goto(addr92);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_Array13_c() : Array
      {
         return [this._ArchitectTemplate_SecurityBuilding_PostitHeaderComponent3_i(),this._ArchitectTemplate_SecurityBuilding_HGroup4_c()];
      }
      
      private function _ArchitectTemplate_SecurityBuilding_PostitHeaderComponent3_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr47);
         }
         _loc1_.id = "effectHeader";
         if(_loc3_ || _loc2_)
         {
            addr47:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr79);
               }
            }
            this.effectHeader = _loc1_;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr79);
         }
         addr79:
         BindingManager.executeBindings(this,"effectHeader",this.effectHeader);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = 22;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr87);
            }
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_HGroup5_i(),this._ArchitectTemplate_SecurityBuilding_HGroup6_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr87);
         }
         addr87:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_HGroup5_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 50;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                        _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_LocaLabel3_i(),this._ArchitectTemplate_SecurityBuilding_BriskImageDynaLib2_i()];
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.id = "moodGroup";
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr103);
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr103);
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr103);
            }
            this.moodGroup = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr103);
         }
         BindingManager.executeBindings(this,"moodGroup",this.moodGroup);
         addr103:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc3_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.text = "0";
         if(_loc2_ || Boolean(_loc1_))
         {
            addr46:
            _loc1_.id = "moodLabel";
            if(!_loc3_)
            {
               addr51:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.moodLabel = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
                  BindingManager.executeBindings(this,"moodLabel",this.moodLabel);
               }
            }
            return _loc1_;
         }
         §§goto(addr51);
      }
      
      private function _ArchitectTemplate_SecurityBuilding_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "layer_sad_icon";
               if(_loc3_)
               {
                  _loc1_.id = "moodIcon";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
            }
            addr64:
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr69);
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr64);
            }
            §§goto(addr74);
         }
         addr69:
         this.moodIcon = _loc1_;
         if(!_loc2_)
         {
            addr74:
            BindingManager.executeBindings(this,"moodIcon",this.moodIcon);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_HGroup6_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 50;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               addr97:
               this.energyGroup = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr108);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr108);
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityBuilding_LocaLabel4_i(),this._ArchitectTemplate_SecurityBuilding_BriskImageDynaLib3_i()];
            if(_loc2_)
            {
               _loc1_.id = "energyGroup";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr108:
                     return _loc1_;
                  }
                  §§goto(addr97);
               }
            }
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr97);
            }
         }
         BindingManager.executeBindings(this,"energyGroup",this.energyGroup);
         §§goto(addr97);
      }
      
      private function _ArchitectTemplate_SecurityBuilding_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc3_)
            {
               _loc1_.text = "0";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "energyLabel";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr79);
               }
               addr69:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr79);
               }
               §§goto(addr84);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr69);
            }
            §§goto(addr79);
         }
         addr79:
         this.energyLabel = _loc1_;
         if(!_loc2_)
         {
            addr84:
            BindingManager.executeBindings(this,"energyLabel",this.energyLabel);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityBuilding_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr79:
            this.energyIcon = _loc1_;
            if(_loc3_)
            {
               BindingManager.executeBindings(this,"energyIcon",this.energyIcon);
            }
            §§goto(addr90);
         }
         _loc1_.dynaBmpSourceName = "energy_icon";
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "energyIcon";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr90:
                  return _loc1_;
               }
            }
         }
         §§goto(addr79);
      }
      
      private function _ArchitectTemplate_SecurityBuilding_DynamicImageButton3_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!_loc2_)
            {
               _loc1_.right = 24;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.top = 15;
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("click",this.__effectFeatureButton_click);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr102);
                  }
                  §§goto(addr86);
               }
               addr69:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr86:
                  this.effectFeatureButton = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr102);
            }
            BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
            §§goto(addr102);
         }
         _loc1_.id = "effectFeatureButton";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr69);
               }
            }
            §§goto(addr86);
         }
         addr102:
         return _loc1_;
      }
      
      public function __effectFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.handleEffectFeatureClick();
         }
      }
      
      public function ___ArchitectTemplate_SecurityBuilding_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._597326554buildNowButton = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  addr70:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
               }
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr70);
            }
         }
         addr78:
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
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._1364013995center = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
         addr72:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1976000313constructionStepsComponent = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"constructionStepsComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get costComponent() : BuildingCostComponent
      {
         return this._1253508016costComponent;
      }
      
      public function set costComponent(param1:BuildingCostComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1253508016costComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1253508016costComponent = param1;
                  if(!(_loc3_ && Boolean(param1)))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectFeatureButton() : DynamicImageButton
      {
         return this._1768900535effectFeatureButton;
      }
      
      public function set effectFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1768900535effectFeatureButton;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this._1768900535effectFeatureButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectHeader() : PostitHeaderComponent
      {
         return this._713468034effectHeader;
      }
      
      public function set effectHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._713468034effectHeader;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectHeader",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._713468034effectHeader = param1;
         if(_loc3_)
         {
            §§goto(addr53);
         }
         addr72:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._911984155effectsComponent = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsComponent",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get energyGroup() : HGroup
      {
         return this._1840699177energyGroup;
      }
      
      public function set energyGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1840699177energyGroup;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1840699177energyGroup = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyGroup",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get energyIcon() : BriskImageDynaLib
      {
         return this._1464688417energyIcon;
      }
      
      public function set energyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1464688417energyIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         this._1464688417energyIcon = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyIcon",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get energyLabel() : LocaLabel
      {
         return this._1836601012energyLabel;
      }
      
      public function set energyLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1836601012energyLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1836601012energyLabel = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyLabel",_loc2_,param1));
               }
            }
         }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1684755691flavorText = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
         addr73:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodGroup",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._899936824moodGroup = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._306079728moodIcon = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodIcon",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodLabel() : LocaLabel
      {
         return this._895838659moodLabel;
      }
      
      public function set moodLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._895838659moodLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._895838659moodLabel = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodLabel",_loc2_,param1));
            }
         }
         addr73:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._188635812restrictionFeatureButton = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionFeatureButton",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionGfx() : BriskImageDynaLib
      {
         return this._294445069restrictionGfx;
      }
      
      public function set restrictionGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._294445069restrictionGfx;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._294445069restrictionGfx = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionGroup() : StickyNoteComponent
      {
         return this._505777645restrictionGroup;
      }
      
      public function set restrictionGroup(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._505777645restrictionGroup;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr78);
         }
         this._505777645restrictionGroup = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionHeader() : PostitHeaderComponent
      {
         return this._1516951929restrictionHeader;
      }
      
      public function set restrictionHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1516951929restrictionHeader;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1516951929restrictionHeader = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionName() : LocaLabel
      {
         return this._538066039restrictionName;
      }
      
      public function set restrictionName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._538066039restrictionName;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._538066039restrictionName = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get securityFeatureButton() : DynamicImageButton
      {
         return this._224099944securityFeatureButton;
      }
      
      public function set securityFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._224099944securityFeatureButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr67);
         }
         this._224099944securityFeatureButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityFeatureButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityHeader() : PostitHeaderComponent
      {
         return this._1027222035securityHeader;
      }
      
      public function set securityHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1027222035securityHeader;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1027222035securityHeader = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityHeader",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityList() : List
      {
         return this._807992318securityList;
      }
      
      public function set securityList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._807992318securityList;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._807992318securityList = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityList",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
   }
}

