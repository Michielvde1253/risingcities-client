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
   
   public class ArchitectTemplate_SecurityDevice extends Group
   {
      public static const NAME:String = "ArchitectTemplate_SecurityDevice";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "ArchitectTemplate_SecurityDevice";
      }
      
      private var _597326554buildNowButton:MultistateButton;
      
      private var _1364013995center:DetailsCenterComponent;
      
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
      
      public function ArchitectTemplate_SecurityDevice()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.percentWidth = 100;
                  if(_loc2_)
                  {
                     this.percentHeight = 100;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr81:
                     this.addEventListener("creationComplete",this.___ArchitectTemplate_SecurityDevice_Group1_creationComplete);
                  }
               }
            }
            this.mxmlContent = [this._ArchitectTemplate_SecurityDevice_HGroup1_c(),this._ArchitectTemplate_SecurityDevice_Group2_c(),this._ArchitectTemplate_SecurityDevice_VGroup2_c(),this._ArchitectTemplate_SecurityDevice_Group3_c()];
            if(!(_loc1_ && _loc1_))
            {
               §§goto(addr81);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this.effectHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            if(_loc3_)
            {
            }
            §§goto(addr114);
         }
         this.securityHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.securitygrade");
         if(!(_loc4_ && _loc3_))
         {
            §§push(this.buildNowButton);
            if(_loc3_)
            {
               §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
               addr89:
               if(!(_loc4_ && _loc2_))
               {
                  this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(this.buildNowButton);
                  }
               }
               var _loc2_:Boolean;
               this.restrictionFeatureButton.includeInLayout = _loc2_ = false;
               this.restrictionFeatureButton.visible = _loc2_;
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr114);
               }
            }
            §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr89);
            }
            §§goto(addr114);
         }
         addr114:
         this.setupCenter();
         if(_loc3_ || _loc2_)
         {
            this.updateAll();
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
         if(!(_loc1_ && _loc1_))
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
         if(_loc3_ || _loc3_)
         {
            dispatchEvent(new Event("buildNow"));
         }
      }
      
      private function handleRestrictionFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event("restrictionFeatureClick"));
         }
      }
      
      public function setData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._data = param1.bluePrintVO;
            if(_loc2_)
            {
               this._veryData = param1;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            invalidateProperties();
         }
      }
      
      private function updateAll() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.flavorText.text = this._veryData.descriptionVo.descriptionText;
            if(_loc2_)
            {
               addr178:
               §§push(this._veryData.buildableLandVO.visualName);
               if(_loc2_ || _loc2_)
               {
                  if(§§pop() != "")
                  {
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§push(this.restrictionGfx);
                        if(!(_loc1_ && _loc1_))
                        {
                           §§push(this._veryData);
                           if(!(_loc1_ && Boolean(this)))
                           {
                              §§push(§§pop().buildableLandVO);
                              if(_loc2_ || _loc1_)
                              {
                                 §§push(§§pop().visualLibName);
                                 if(_loc2_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    §§goto(addr296);
                                 }
                                 addr106:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 addr123:
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§goto(addr116);
                                    §§push(this.restrictionGfx);
                                 }
                                 this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                                 if(!(_loc1_ && Boolean(this)))
                                 {
                                    §§push(this.restrictionGroup);
                                    if(!(_loc1_ && _loc2_))
                                    {
                                       §§push(true);
                                       if(_loc2_)
                                       {
                                          §§pop().visible = §§pop();
                                          if(_loc2_)
                                          {
                                             addr159:
                                          }
                                       }
                                       §§goto(addr277);
                                    }
                                    addr163:
                                    §§pop().visible = §§pop();
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr277);
                                 }
                              }
                              addr120:
                              §§pop().toolTip = §§pop().toolTip;
                              addr119:
                              if(!_loc1_)
                              {
                                 §§goto(addr123);
                              }
                              §§goto(addr159);
                           }
                           addr118:
                           §§goto(addr119);
                           §§push(§§pop().buildableLandVO);
                        }
                        §§push(this._veryData);
                        if(_loc2_)
                        {
                           §§push(§§pop().buildableLandVO);
                           if(!_loc1_)
                           {
                              §§push(§§pop().visualName);
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§goto(addr106);
                              }
                           }
                           §§goto(addr120);
                        }
                        §§goto(addr118);
                     }
                     this.costComponent.setData(this._veryData.costVOList);
                     §§goto(addr262);
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr163);
                  §§push(false);
               }
               §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
               if(!(_loc1_ && _loc1_))
               {
                  §§push(§§pop() == §§pop());
                  if(!(_loc1_ && Boolean(this)))
                  {
                     if(!§§pop())
                     {
                        if(_loc1_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr213);
                  }
                  §§pop();
                  if(!_loc1_)
                  {
                     addr210:
                     §§push(this._data.state);
                     §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
                  }
                  §§goto(addr253);
               }
               addr213:
               if(§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this.costComponent);
                     if(!_loc1_)
                     {
                        §§push("noCosts");
                        if(_loc2_)
                        {
                           §§pop().currentState = §§pop();
                           if(_loc2_ || _loc1_)
                           {
                           }
                           §§goto(addr286);
                        }
                        addr259:
                        §§pop().currentState = §§pop();
                        if(!_loc1_)
                        {
                           §§goto(addr262);
                        }
                        §§goto(addr286);
                     }
                     addr245:
                     §§pop().invalidateProperties();
                     if(_loc2_ || Boolean(this))
                     {
                        addr253:
                        §§goto(addr277);
                     }
                  }
                  §§goto(addr277);
               }
               else
               {
                  §§push(this.costComponent);
                  if(_loc2_)
                  {
                     addr258:
                     §§goto(addr259);
                     §§push("hasCosts");
                  }
               }
               addr262:
               if(!_loc1_)
               {
                  addr277:
                  this.setEffects();
                  if(_loc2_ || Boolean(this))
                  {
                     addr286:
                     this.securityList.dataProvider = this._veryData.securityVoList;
                     if(_loc1_)
                     {
                     }
                     §§goto(addr296);
                  }
                  this.setTooltips();
                  §§goto(addr296);
               }
               addr296:
               if(!_loc1_)
               {
                  §§push(this.restrictionGfx);
                  if(_loc1_ && _loc2_)
                  {
                  }
                  addr116:
                  §§push(this._veryData);
               }
               return;
               §§push(§§pop() == §§pop());
            }
            §§push(this._data);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(§§pop().state);
               if(!_loc1_)
               {
                  §§goto(addr178);
               }
            }
            §§goto(addr210);
         }
         §§push(this.costComponent);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr245);
         }
         else
         {
            §§goto(addr258);
         }
      }
      
      private function setEffects() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:BlueprintImageValueVO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._veryData.consequenceVOList.source;
         for each(_loc1_ in _loc3_)
         {
            if(_loc5_)
            {
               §§push(_loc1_.effectType);
               if(_loc5_)
               {
                  if(§§pop() == "")
                  {
                     continue;
                  }
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     §§push(_loc1_.effectType);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(MainLayerProxy.ENERGY);
                        if(!_loc4_)
                        {
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 §§push(this.energyIcon);
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    §§push(_loc1_.visualName);
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§pop().dynaBmpSourceName = §§pop();
                                       addr159:
                                       if(!_loc4_)
                                       {
                                          §§push(this.energyIcon);
                                       }
                                       this.moodIcon.dynaLibName = _loc1_.visualLibName;
                                       if(!(_loc4_ && Boolean(_loc1_)))
                                       {
                                          addr171:
                                          §§push(this.moodLabel);
                                          if(_loc5_ || Boolean(_loc1_))
                                          {
                                             §§pop().setStyle("color",_loc1_.valueColor);
                                             if(_loc4_)
                                             {
                                                continue;
                                             }
                                          }
                                          §§pop().text = _loc1_.textLabel;
                                       }
                                       continue;
                                    }
                                    addr100:
                                    §§pop().dynaLibName = §§pop();
                                    if(!_loc4_)
                                    {
                                       §§push(this.energyLabel);
                                       if(!_loc4_)
                                       {
                                          §§pop().setStyle("color",_loc1_.valueColor);
                                          if(!(_loc4_ && Boolean(_loc2_)))
                                          {
                                             §§push(this.energyLabel);
                                          }
                                          else
                                          {
                                             addr143:
                                             §§push(this.moodIcon);
                                             if(_loc5_)
                                             {
                                                §§push(_loc1_.visualName);
                                                if(!_loc4_)
                                                {
                                                   §§pop().dynaBmpSourceName = §§pop();
                                                   if(!(_loc4_ && _loc3_))
                                                   {
                                                      §§goto(addr159);
                                                   }
                                                }
                                             }
                                             §§goto(addr159);
                                          }
                                          §§goto(addr171);
                                       }
                                       §§pop().text = _loc1_.textLabel;
                                       if(!(_loc5_ || Boolean(_loc1_)))
                                       {
                                          §§goto(addr171);
                                       }
                                    }
                                 }
                                 §§goto(addr100);
                                 §§push(_loc1_.visualLibName);
                              }
                              continue;
                           }
                           §§push(_loc1_.effectType);
                        }
                        addr135:
                        if(§§pop() != §§pop())
                        {
                           continue;
                        }
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr143);
                        }
                     }
                  }
               }
               §§goto(addr135);
               §§push(MainLayerProxy.MOOD);
            }
            §§goto(addr171);
            §§push(this.moodLabel);
         }
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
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
         if(!(_loc3_ && _loc2_))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight"));
         if(_loc4_ || _loc2_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(this.center);
            if(!(_loc3_ && _loc2_))
            {
               §§push("tooltipLeftScroll");
               if(_loc4_)
               {
                  §§push(_loc1_);
                  if(_loc4_ || _loc3_)
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     addr116:
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(this.center);
                     }
                     §§push(this._data);
                     if(_loc4_ || _loc3_)
                     {
                        §§push(§§pop().permissionBuyable);
                        if(!_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc3_ && _loc3_)
                           {
                           }
                           addr158:
                           addr159:
                           if(!§§pop())
                           {
                              if(_loc4_)
                              {
                              }
                              §§goto(addr199);
                           }
                           addr162:
                           this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
                           if(_loc3_)
                           {
                           }
                           this.securityFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.securityRanges");
                           §§goto(addr199);
                        }
                        if(§§pop())
                        {
                           if(_loc4_ || _loc2_)
                           {
                              §§pop();
                              if(_loc4_)
                              {
                                 addr148:
                                 §§push(this._data);
                              }
                              §§goto(addr199);
                           }
                           §§goto(addr158);
                        }
                        §§goto(addr159);
                     }
                     §§push(§§pop().locked);
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     §§goto(addr158);
                  }
                  addr79:
                  §§pop().setStyle(§§pop(),§§pop());
                  if(!_loc3_)
                  {
                     this.energyGroup.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.energy");
                     if(_loc4_)
                     {
                        this.moodGroup.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.mood");
                        if(_loc4_)
                        {
                           this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
                           if(!_loc3_)
                           {
                              §§goto(addr116);
                           }
                           §§goto(addr148);
                        }
                     }
                  }
                  §§goto(addr162);
               }
               addr78:
               §§goto(addr79);
               §§push(_loc2_);
            }
            §§goto(addr78);
            §§push("tooltipRightScroll");
         }
         this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
         if(_loc4_ || _loc1_)
         {
            §§goto(addr158);
         }
         addr199:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!(_loc2_ && _loc2_))
            {
               this.setupCenter();
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr51);
            }
            this.setTooltips();
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr51);
         }
         this.updateAll();
         addr51:
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            §§push(this._data);
            if(!(_loc5_ && _loc2_))
            {
               §§push(§§pop().state);
               if(!_loc5_)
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
                              if(!_loc5_)
                              {
                                 §§pop().enabled = §§pop();
                                 if(!_loc5_)
                                 {
                                    §§push(this.buildNowButton);
                                    if(!(_loc5_ && _loc1_))
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(!_loc5_)
                                       {
                                          §§pop().label = §§pop();
                                          if(!(_loc5_ && _loc3_))
                                          {
                                             §§push(this.buildNowButton);
                                             if(_loc4_ || _loc3_)
                                             {
                                                §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                                if(_loc4_ || _loc3_)
                                                {
                                                   §§pop().toolTip = §§pop();
                                                   if(_loc4_)
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(!_loc5_)
                                                      {
                                                         §§push("button_icon_build");
                                                         if(_loc4_)
                                                         {
                                                            §§pop().imageNameLeft = §§pop();
                                                            if(_loc5_)
                                                            {
                                                               addr224:
                                                               §§push(this.buildNowButton);
                                                               if(_loc4_)
                                                               {
                                                                  §§push("gui_resources_icons");
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                                  addr299:
                                                                  §§pop().imageNameRight = §§pop();
                                                                  if(_loc4_ || _loc2_)
                                                                  {
                                                                  }
                                                                  addr384:
                                                                  §§push(this.buildNowButton);
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            addr529:
                                                            addr549:
                                                            addr531:
                                                            §§push(Boolean(this.buildNowButton.enabled));
                                                            if(_loc4_ || _loc3_)
                                                            {
                                                               addr540:
                                                               if(§§pop())
                                                               {
                                                                  if(_loc4_ || Boolean(this))
                                                                  {
                                                                  }
                                                                  addr563:
                                                                  §§push(!§§pop());
                                                               }
                                                            }
                                                            §§pop();
                                                            §§push(this._data.state == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                            if(!(_loc5_ && _loc3_))
                                                            {
                                                               §§goto(addr563);
                                                            }
                                                         }
                                                         §§pop().libNameRight = §§pop();
                                                         if(_loc4_ || Boolean(this))
                                                         {
                                                         }
                                                         addr422:
                                                         §§push(this.buildNowButton);
                                                         if(!(_loc5_ && _loc3_))
                                                         {
                                                            §§push(this.buildNowButton);
                                                            if(!_loc5_)
                                                            {
                                                               addr435:
                                                               §§push(Boolean(§§pop().enabled));
                                                               if(!(_loc5_ && _loc1_))
                                                               {
                                                                  addr444:
                                                                  §§push(§§pop());
                                                                  if(_loc4_)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc4_ || Boolean(this))
                                                                        {
                                                                           addr455:
                                                                           §§pop();
                                                                           if(_loc4_ || Boolean(this))
                                                                           {
                                                                           }
                                                                           §§goto(addr529);
                                                                        }
                                                                     }
                                                                     addr483:
                                                                     §§pop().enabled = §§pop();
                                                                     if(_loc4_)
                                                                     {
                                                                        addr486:
                                                                        §§push(this.buildNowButton);
                                                                        if(_loc4_)
                                                                        {
                                                                        }
                                                                        §§goto(addr529);
                                                                     }
                                                                     addr565:
                                                                     var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                                                     var _loc2_:* = false;
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§push(this._data);
                                                                        if(!_loc5_)
                                                                        {
                                                                           §§push(§§pop().permissionBuyable);
                                                                           if(_loc4_ || Boolean(this))
                                                                           {
                                                                              if(§§pop())
                                                                              {
                                                                                 §§goto(addr626);
                                                                              }
                                                                           }
                                                                           §§goto(addr608);
                                                                        }
                                                                        if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                                                        {
                                                                           addr622:
                                                                           if(!_loc5_)
                                                                           {
                                                                              addr608:
                                                                              _loc2_ = §§pop();
                                                                              if(_loc4_)
                                                                              {
                                                                              }
                                                                              addr626:
                                                                              if(!_loc5_)
                                                                              {
                                                                                 §§push(this._data);
                                                                              }
                                                                              return;
                                                                              §§push(true);
                                                                           }
                                                                           this.center.data = _loc1_;
                                                                           §§goto(addr626);
                                                                        }
                                                                     }
                                                                     _loc1_.blueprintVO = this._data;
                                                                     if(_loc4_ || Boolean(_loc1_))
                                                                     {
                                                                        §§goto(addr622);
                                                                     }
                                                                     §§goto(addr626);
                                                                  }
                                                                  addr518:
                                                                  if(§§pop())
                                                                  {
                                                                     if(!(_loc5_ && _loc2_))
                                                                     {
                                                                        §§pop();
                                                                        if(_loc4_)
                                                                        {
                                                                        }
                                                                        §§goto(addr529);
                                                                     }
                                                                     §§goto(addr549);
                                                                  }
                                                                  §§goto(addr540);
                                                               }
                                                               addr475:
                                                               §§push(!§§pop());
                                                               if(!(_loc5_ && Boolean(this)))
                                                               {
                                                                  §§goto(addr483);
                                                               }
                                                               §§goto(addr563);
                                                            }
                                                            §§goto(addr531);
                                                         }
                                                         §§push(this._data);
                                                         if(!_loc5_)
                                                         {
                                                            addr494:
                                                            §§push(§§pop().userCanAfford);
                                                            if(_loc4_ || _loc3_)
                                                            {
                                                               §§push(!§§pop());
                                                               if(!(_loc5_ && Boolean(_loc1_)))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc4_ || Boolean(_loc1_))
                                                                  {
                                                                     §§goto(addr518);
                                                                  }
                                                                  §§goto(addr540);
                                                               }
                                                               §§goto(addr529);
                                                            }
                                                         }
                                                         §§goto(addr529);
                                                         addr357:
                                                      }
                                                      addr381:
                                                      §§pop().imageNameRight = "layer_cc_icon";
                                                      addr380:
                                                      if(!_loc5_)
                                                      {
                                                         §§goto(addr384);
                                                      }
                                                      addr394:
                                                      §§push(this.buildNowButton);
                                                      if(_loc4_ || _loc2_)
                                                      {
                                                      }
                                                      §§goto(addr529);
                                                   }
                                                   addr314:
                                                   §§push(this.buildNowButton);
                                                   if(!(_loc5_ && _loc2_))
                                                   {
                                                      §§push(true);
                                                      if(!(_loc5_ && _loc2_))
                                                      {
                                                         §§pop().showSparkle = §§pop();
                                                         if(_loc4_)
                                                         {
                                                            §§push(this.buildNowButton);
                                                            if(_loc4_)
                                                            {
                                                               §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                                               if(!(_loc5_ && Boolean(this)))
                                                               {
                                                                  addr349:
                                                                  §§pop().toolTip = §§pop();
                                                                  if(_loc4_ || _loc2_)
                                                                  {
                                                                     §§goto(addr357);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§goto(addr384);
                                                                  }
                                                               }
                                                               addr414:
                                                               §§pop().toolTip = §§pop();
                                                               if(_loc5_ && Boolean(_loc1_))
                                                               {
                                                               }
                                                               §§goto(addr486);
                                                            }
                                                         }
                                                         §§goto(addr422);
                                                      }
                                                      §§goto(addr444);
                                                   }
                                                   §§goto(addr529);
                                                }
                                                addr181:
                                                §§pop().imageNameRight = §§pop();
                                                if(_loc4_)
                                                {
                                                }
                                                §§goto(addr422);
                                             }
                                             addr463:
                                             §§push(this._data);
                                             if(!_loc5_)
                                             {
                                                §§push(§§pop().locked);
                                                if(_loc4_ || _loc3_)
                                                {
                                                   §§goto(addr475);
                                                }
                                                §§goto(addr540);
                                             }
                                             §§goto(addr494);
                                          }
                                          §§push(this.buildNowButton);
                                          if(_loc4_ || _loc2_)
                                          {
                                             §§push("gui_popups_paperPopup");
                                             if(_loc4_ || _loc2_)
                                             {
                                                §§pop().libNameLeft = §§pop();
                                                if(!_loc5_)
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(!(_loc5_ && _loc3_))
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(!(_loc5_ && Boolean(_loc1_)))
                                                      {
                                                         §§push("");
                                                         if(_loc4_)
                                                         {
                                                            addr255:
                                                            §§push(§§pop());
                                                            if(!_loc5_)
                                                            {
                                                               var _loc3_:* = §§pop();
                                                               if(!(_loc5_ && Boolean(this)))
                                                               {
                                                                  §§pop().libNameRight = §§pop();
                                                                  if(!(_loc5_ && _loc2_))
                                                                  {
                                                                     §§push(_loc3_);
                                                                     if(_loc4_ || _loc3_)
                                                                     {
                                                                        if(_loc4_)
                                                                        {
                                                                           §§goto(addr181);
                                                                        }
                                                                        §§goto(addr529);
                                                                     }
                                                                     §§goto(addr422);
                                                                  }
                                                                  addr257:
                                                                  if(_loc4_ || Boolean(_loc1_))
                                                                  {
                                                                  }
                                                                  §§goto(addr349);
                                                               }
                                                               addr256:
                                                               §§goto(addr257);
                                                               §§push(_loc3_);
                                                            }
                                                            §§pop().libNameLeft = §§pop();
                                                            §§goto(addr256);
                                                         }
                                                         else
                                                         {
                                                            addr253:
                                                            §§push(§§pop());
                                                         }
                                                         _loc3_ = §§pop();
                                                         §§goto(addr255);
                                                      }
                                                      §§goto(addr435);
                                                   }
                                                }
                                                §§goto(addr394);
                                             }
                                             §§goto(addr299);
                                          }
                                          §§goto(addr463);
                                       }
                                       addr265:
                                       §§pop().imageNameLeft = §§pop();
                                       if(_loc5_ && Boolean(this))
                                       {
                                       }
                                       §§goto(addr394);
                                    }
                                    §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§goto(addr414);
                                    }
                                    §§goto(addr529);
                                 }
                                 §§push(this.buildNowButton);
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr529);
                              }
                              §§pop().showPlus = §§pop();
                              §§goto(addr565);
                           }
                           addr388:
                           §§push(false);
                           if(_loc4_)
                           {
                              §§pop().showSparkle = §§pop();
                              if(_loc4_)
                              {
                                 §§goto(addr394);
                              }
                              §§goto(addr483);
                           }
                           §§goto(addr455);
                        }
                        addr273:
                        §§push(this._data);
                        if(_loc4_)
                        {
                        }
                        if(§§pop().state == BlueprintVo.STATE_PERMISSION_AVAILABLE)
                        {
                           if(_loc5_ && Boolean(_loc1_))
                           {
                           }
                           §§goto(addr299);
                        }
                        §§goto(addr422);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(!(_loc5_ && Boolean(_loc1_)))
                        {
                           §§push(true);
                           if(!_loc5_)
                           {
                              §§pop().enabled = §§pop();
                              if(_loc4_ || Boolean(_loc1_))
                              {
                                 §§push(this.buildNowButton);
                                 if(!_loc5_)
                                 {
                                    §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                                    if(_loc4_)
                                    {
                                       §§pop().label = §§pop();
                                       if(!(_loc5_ && _loc3_))
                                       {
                                          §§goto(addr224);
                                       }
                                       addr292:
                                       §§push(this.buildNowButton);
                                       if(_loc4_)
                                       {
                                          §§push("dd_button_icon");
                                          if(!_loc5_)
                                          {
                                             §§goto(addr299);
                                          }
                                          else
                                          {
                                             §§goto(addr381);
                                          }
                                       }
                                       §§goto(addr388);
                                    }
                                    §§goto(addr265);
                                 }
                                 §§goto(addr529);
                              }
                              §§goto(addr273);
                           }
                           §§goto(addr455);
                        }
                     }
                     §§push(this.buildNowButton);
                     if(!(_loc5_ && _loc2_))
                     {
                        §§goto(addr253);
                        §§push("");
                     }
                     §§goto(addr435);
                  }
                  addr289:
                  if(§§pop() == §§pop())
                  {
                     if(_loc4_)
                     {
                        §§goto(addr292);
                     }
                     §§goto(addr314);
                  }
                  else
                  {
                     §§goto(addr273);
                     §§push(this._data);
                  }
                  §§goto(addr422);
               }
               addr285:
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(_loc4_)
               {
                  §§goto(addr289);
               }
               §§goto(addr273);
            }
            §§push(§§pop().state);
            if(!(_loc5_ && _loc2_))
            {
               §§goto(addr285);
            }
            §§goto(addr273);
         }
         §§push(this.buildNowButton);
         if(_loc4_ || Boolean(_loc1_))
         {
            §§goto(addr380);
         }
         §§goto(addr422);
      }
      
      private function _ArchitectTemplate_SecurityDevice_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 25;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
                  addr79:
                  _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_LocaLabel1_i()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr91);
               }
            }
            §§goto(addr86);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.top = -9;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr79);
         }
         addr86:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr91);
            }
         }
         addr91:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxWidth = 690;
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc3_)
                  {
                     _loc1_.id = "flavorText";
                     if(_loc3_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr74:
                        this.flavorText = _loc1_;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           addr84:
                           BindingManager.executeBindings(this,"flavorText",this.flavorText);
                        }
                     }
                     return _loc1_;
                  }
               }
            }
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr74);
         }
         §§goto(addr84);
      }
      
      private function _ArchitectTemplate_SecurityDevice_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 240;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.height = 300;
               if(!_loc2_)
               {
                  _loc1_.left = 4;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr86);
               }
            }
         }
         _loc1_.bottom = 10;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_BuildingCostComponent1_i(),this._ArchitectTemplate_SecurityDevice_StickyNoteComponent1_i()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr86);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.top = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.height = 115;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr67);
            }
            addr62:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr67);
               }
               addr67:
               _loc1_.document = this;
               if(!(_loc2_ && _loc3_))
               {
                  addr84:
                  this.costComponent = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr100);
               }
               BindingManager.executeBindings(this,"costComponent",this.costComponent);
               addr100:
               return _loc1_;
            }
            §§goto(addr84);
         }
         _loc1_.id = "costComponent";
         if(_loc3_)
         {
            §§goto(addr62);
         }
         §§goto(addr84);
      }
      
      private function _ArchitectTemplate_SecurityDevice_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.bottom = 28;
               if(_loc3_)
               {
                  _loc1_.height = 126;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr57:
                  _loc1_.visible = false;
                  if(_loc3_)
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_SecurityDevice_Array4_c);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr118);
                  }
                  §§goto(addr80);
               }
               _loc1_.id = "restrictionGroup";
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr80);
               }
               addr80:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     addr97:
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr118);
                  }
                  §§goto(addr112);
               }
               this.restrictionGroup = _loc1_;
               if(_loc3_)
               {
                  addr112:
                  BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
                  §§goto(addr118);
               }
               addr118:
               return _loc1_;
            }
            _loc1_.tapeLeft = true;
            if(_loc2_)
            {
            }
            §§goto(addr97);
         }
         _loc1_.tapeRight = true;
         if(_loc3_)
         {
            §§goto(addr57);
         }
         §§goto(addr97);
      }
      
      private function _ArchitectTemplate_SecurityDevice_Array4_c() : Array
      {
         return [this._ArchitectTemplate_SecurityDevice_DynamicImageButton1_i(),this._ArchitectTemplate_SecurityDevice_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_SecurityDevice_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_ && _loc3_)
            {
            }
            addr58:
            _loc1_.id = "restrictionFeatureButton";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr101);
                  }
                  §§goto(addr95);
               }
            }
            §§goto(addr90);
         }
         _loc1_.right = 8;
         if(!_loc3_)
         {
            _loc1_.top = -10;
            if(_loc3_ && Boolean(this))
            {
            }
            addr90:
            this.restrictionFeatureButton = _loc1_;
            if(_loc2_)
            {
               addr95:
               BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
               §§goto(addr101);
            }
            addr101:
            return _loc1_;
         }
         _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
         if(_loc2_)
         {
         }
         §§goto(addr58);
      }
      
      public function __restrictionFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.handleRestrictionFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_SecurityDevice_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.top = 9;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_PostitHeaderComponent1_i(),this._ArchitectTemplate_SecurityDevice_HGroup2_c()];
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr76);
                  }
               }
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "restrictionHeader";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr69:
               BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
            }
            §§goto(addr75);
         }
         this.restrictionHeader = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr75:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_ && Boolean(this))
            {
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_BriskImageDynaLib1_i(),this._ArchitectTemplate_SecurityDevice_LocaLabel2_i()];
            §§goto(addr47);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            addr47:
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     addr78:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _ArchitectTemplate_SecurityDevice_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr89);
         }
         _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "restrictionGfx";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr89);
         }
         this.restrictionGfx = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
         }
         addr89:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "restrictionName";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.restrictionName = _loc1_;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
         addr79:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.left = 240;
            if(!_loc2_)
            {
               _loc1_.right = 220;
               if(_loc3_)
               {
               }
               addr67:
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               addr103:
               _loc1_.document = this;
               §§goto(addr106);
            }
            _loc1_.gap = 15;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr89);
            }
            addr98:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr103);
               }
            }
            §§goto(addr103);
         }
         _loc1_.height = 300;
         if(_loc3_)
         {
            _loc1_.bottom = 15;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalAlign = "top";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr67);
               }
               §§goto(addr98);
            }
            addr89:
            _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_DetailsCenterComponent1_i(),this._ArchitectTemplate_SecurityDevice_MultistateButton1_i()];
            if(_loc2_)
            {
            }
            addr106:
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _ArchitectTemplate_SecurityDevice_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(!_loc3_)
         {
            _loc1_.id = "center";
            if(_loc2_)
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
                  §§goto(addr52);
               }
            }
         }
         this.center = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"center",this.center);
         }
         addr52:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 204;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(!_loc2_)
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(!_loc2_)
                  {
                     _loc1_.id = "buildNowButton";
                     if(_loc3_)
                     {
                     }
                     addr84:
                     BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
                  }
                  §§goto(addr90);
               }
               addr79:
               this.buildNowButton = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr84);
               }
               §§goto(addr90);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            addr90:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _ArchitectTemplate_SecurityDevice_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 220;
            if(!_loc2_)
            {
               _loc1_.height = 300;
               if(_loc3_)
               {
               }
            }
            §§goto(addr52);
         }
         _loc1_.right = 0;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr52:
            _loc1_.bottom = 5;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr69:
               _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_StickyNoteComponent2_c(),this._ArchitectTemplate_SecurityDevice_Group4_c()];
               if(_loc2_)
               {
               }
               §§goto(addr86);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            addr86:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _ArchitectTemplate_SecurityDevice_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.width = 230;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.right = -4;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.top = -5;
                  if(_loc2_)
                  {
                     _loc1_.height = 200;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.tapeTop = true;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_SecurityDevice_Array9_c);
                     if(!(_loc3_ && Boolean(_loc1_)))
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
               §§goto(addr99);
            }
         }
         _loc1_.document = this;
         addr99:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_Array9_c() : Array
      {
         return [this._ArchitectTemplate_SecurityDevice_VGroup3_c(),this._ArchitectTemplate_SecurityDevice_DynamicImageButton2_i()];
      }
      
      private function _ArchitectTemplate_SecurityDevice_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.gap = 8;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr97);
            }
            §§goto(addr87);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.paddingTop = 3;
               if(_loc2_ || _loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_PostitHeaderComponent2_i(),this._ArchitectTemplate_SecurityDevice_List1_i()];
            if(_loc2_)
            {
               addr87:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr97);
                  }
               }
               §§goto(addr97);
            }
         }
         addr97:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.id = "securityHeader";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  addr73:
                  BindingManager.executeBindings(this,"securityHeader",this.securityHeader);
               }
            }
            this.securityHeader = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr73);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
            }
            addr91:
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr96:
               this.securityList = _loc1_;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr112);
            }
            §§goto(addr106);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_SecurityDevice_ClassFactory1_c();
            if(_loc3_ || _loc3_)
            {
               _loc1_.setStyle("skinClass",ArchitectSecuritygradeListSkin);
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr106:
               BindingManager.executeBindings(this,"securityList",this.securityList);
               addr112:
               return _loc1_;
            }
         }
         _loc1_.id = "securityList";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr91);
               }
            }
         }
         §§goto(addr96);
      }
      
      private function _ArchitectTemplate_SecurityDevice_ClassFactory1_c() : ClassFactory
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
      
      private function _ArchitectTemplate_SecurityDevice_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(_loc3_)
               {
                  _loc1_.top = -10;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr106);
               }
               §§goto(addr74);
            }
         }
         _loc1_.addEventListener("click",this.__securityFeatureButton_click);
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "securityFeatureButton";
            if(_loc3_ || _loc3_)
            {
               §§goto(addr74);
            }
            addr74:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr106);
            }
            this.securityFeatureButton = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr106);
         }
         addr106:
         BindingManager.executeBindings(this,"securityFeatureButton",this.securityFeatureButton);
         return _loc1_;
      }
      
      public function __securityFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleSecuritygradeFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_SecurityDevice_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 235;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.bottom = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.right = -2;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_HGroup3_c(),this._ArchitectTemplate_SecurityDevice_DynamicImageButton3_i()];
               if(_loc2_)
               {
               }
               §§goto(addr81);
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr78:
               _loc1_.document = this;
               §§goto(addr81);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_StickyNoteComponent3_i()];
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               addr76:
               _loc1_.document = this;
               §§goto(addr79);
            }
         }
         addr79:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_StickyNoteComponent3_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.height = 120;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ && Boolean(this))
               {
               }
               addr64:
               _loc1_.id = "effectsComponent";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr74:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr107);
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr107);
            }
            this.effectsComponent = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"effectsComponent",this.effectsComponent);
            }
            addr107:
            return _loc1_;
         }
         _loc1_.tapeLeft = true;
         if(_loc2_)
         {
            _loc1_.tapeRight = true;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_SecurityDevice_Array13_c);
         if(_loc2_)
         {
            §§goto(addr64);
         }
         §§goto(addr74);
      }
      
      private function _ArchitectTemplate_SecurityDevice_Array13_c() : Array
      {
         return [this._ArchitectTemplate_SecurityDevice_PostitHeaderComponent3_i(),this._ArchitectTemplate_SecurityDevice_HGroup4_c()];
      }
      
      private function _ArchitectTemplate_SecurityDevice_PostitHeaderComponent3_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.id = "effectHeader";
         if(!_loc2_)
         {
            §§goto(addr42);
         }
         addr42:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr74);
         }
         this.effectHeader = _loc1_;
         if(_loc3_ || _loc3_)
         {
            addr74:
            BindingManager.executeBindings(this,"effectHeader",this.effectHeader);
            §§goto(addr80);
         }
         addr80:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_)
            {
               _loc1_.top = 22;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  addr82:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_HGroup5_i(),this._ArchitectTemplate_SecurityDevice_HGroup6_i()];
            if(!_loc3_)
            {
               §§goto(addr82);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_HGroup5_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 50;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_LocaLabel3_i(),this._ArchitectTemplate_SecurityDevice_BriskImageDynaLib2_i()];
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.id = "moodGroup";
                           if(_loc2_ || Boolean(this))
                           {
                              if(!_loc1_.document)
                              {
                                 if(_loc2_ || Boolean(this))
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr108);
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr102);
         }
         this.moodGroup = _loc1_;
         if(_loc2_)
         {
            addr102:
            BindingManager.executeBindings(this,"moodGroup",this.moodGroup);
            §§goto(addr108);
         }
         addr108:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.text = "0";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "moodLabel";
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr95);
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr95);
         }
         this.moodLabel = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"moodLabel",this.moodLabel);
         }
         addr95:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_sad_icon";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr46);
            }
            _loc1_.id = "moodIcon";
            if(!_loc3_)
            {
               addr46:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr73);
               }
               this.moodIcon = _loc1_;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr46);
         }
         addr73:
         BindingManager.executeBindings(this,"moodIcon",this.moodIcon);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_HGroup6_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 50;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr75:
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr102);
               }
               §§goto(addr92);
            }
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
            }
            §§goto(addr92);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_SecurityDevice_LocaLabel4_i(),this._ArchitectTemplate_SecurityDevice_BriskImageDynaLib3_i()];
         if(!_loc3_)
         {
            _loc1_.id = "energyGroup";
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr75);
                  }
               }
            }
            §§goto(addr75);
         }
         addr92:
         this.energyGroup = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr102);
         }
         addr102:
         BindingManager.executeBindings(this,"energyGroup",this.energyGroup);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.styleName = "outcomeNeutral";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.text = "0";
               if(_loc2_)
               {
               }
               §§goto(addr78);
            }
            _loc1_.id = "energyLabel";
            if(_loc2_ || _loc2_)
            {
            }
            addr73:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr78);
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr73);
            }
            §§goto(addr78);
         }
         addr78:
         this.energyLabel = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr88:
            BindingManager.executeBindings(this,"energyLabel",this.energyLabel);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_SecurityDevice_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "energy_icon";
               if(_loc2_)
               {
               }
               addr46:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr58:
                     _loc1_.document = this;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr79);
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.id = "energyIcon";
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr46);
            }
            §§goto(addr58);
         }
         this.energyIcon = _loc1_;
         if(!_loc3_)
         {
            addr73:
            BindingManager.executeBindings(this,"energyIcon",this.energyIcon);
            addr79:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _ArchitectTemplate_SecurityDevice_DynamicImageButton3_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc2_)
            {
               _loc1_.right = 24;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr100);
            }
            _loc1_.top = 15;
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__effectFeatureButton_click);
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "effectFeatureButton";
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr100);
               }
               addr90:
               this.effectFeatureButton = _loc1_;
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr100);
               }
            }
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr100);
            }
            addr100:
            BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      public function __effectFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.handleEffectFeatureClick();
         }
      }
      
      public function ___ArchitectTemplate_SecurityDevice_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._597326554buildNowButton = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get center() : DetailsCenterComponent
      {
         return this._1364013995center;
      }
      
      public function set center(param1:DetailsCenterComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1364013995center;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1364013995center = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
         addr73:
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
               if(_loc4_)
               {
                  this._1253508016costComponent = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
         addr63:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1768900535effectFeatureButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._713468034effectHeader = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectHeader",_loc2_,param1));
               }
            }
         }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._911984155effectsComponent = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1840699177energyGroup = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyGroup",_loc2_,param1));
         addr73:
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1464688417energyIcon = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyIcon",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr60);
            }
         }
         addr68:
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1836601012energyLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyLabel",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684755691flavorText;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_ || Boolean(param1))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodGroup() : HGroup
      {
         return this._899936824moodGroup;
      }
      
      public function set moodGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._899936824moodGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._899936824moodGroup = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._306079728moodIcon = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodIcon",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr55);
                  }
               }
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._895838659moodLabel;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._895838659moodLabel = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodLabel",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get restrictionFeatureButton() : DynamicImageButton
      {
         return this._188635812restrictionFeatureButton;
      }
      
      public function set restrictionFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._188635812restrictionFeatureButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._188635812restrictionFeatureButton = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionFeatureButton",_loc2_,param1));
         addr68:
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
               if(_loc4_ || Boolean(param1))
               {
                  this._294445069restrictionGfx = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
            }
         }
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._505777645restrictionGroup = param1;
                  if(_loc4_ || Boolean(this))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
         addr73:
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1516951929restrictionHeader = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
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
               if(!_loc4_)
               {
                  this._538066039restrictionName = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
                        }
                     }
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._224099944securityFeatureButton;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._224099944securityFeatureButton = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityFeatureButton",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityHeader() : PostitHeaderComponent
      {
         return this._1027222035securityHeader;
      }
      
      public function set securityHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1027222035securityHeader;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1027222035securityHeader = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityHeader",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get securityList() : List
      {
         return this._807992318securityList;
      }
      
      public function set securityList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._807992318securityList;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityList",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._807992318securityList = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
   }
}

