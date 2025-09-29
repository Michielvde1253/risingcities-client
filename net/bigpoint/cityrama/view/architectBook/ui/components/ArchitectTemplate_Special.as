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
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.CenterItemDataVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.VerifiedBlueprintVo;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.ArchitectImageValueSkin;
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
   
   public class ArchitectTemplate_Special extends Group
   {
      public static const NAME:String = "ArchitectTemplate_Special";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         NAME = "ArchitectTemplate_Special";
      }
      
      private var _597326554buildNowButton:MultistateButton;
      
      private var _1364013995center:DetailsCenterComponent;
      
      private var _1253508016costComponent:BuildingCostComponent;
      
      private var _1768900535effectFeatureButton:DynamicImageButton;
      
      private var _490397341effectsGroup:VGroup;
      
      private var _1961361873effectsHeader:PostitHeaderComponent;
      
      private var _1678527680effectsList:List;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _188635812restrictionFeatureButton:DynamicImageButton;
      
      private var _294445069restrictionGfx:BriskImageDynaLib;
      
      private var _505777645restrictionGroup:StickyNoteComponent;
      
      private var _1516951929restrictionHeader:PostitHeaderComponent;
      
      private var _538066039restrictionName:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintVo;
      
      private var _veryData:VerifiedBlueprintVo;
      
      public function ArchitectTemplate_Special()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.percentWidth = 100;
                  if(!_loc1_)
                  {
                     this.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr86);
            }
         }
         this.mxmlContent = [this._ArchitectTemplate_Special_HGroup1_c(),this._ArchitectTemplate_Special_Group2_c(),this._ArchitectTemplate_Special_VGroup2_c(),this._ArchitectTemplate_Special_Group3_c()];
         if(_loc2_ || _loc1_)
         {
            this.addEventListener("creationComplete",this.___ArchitectTemplate_Special_Group1_creationComplete);
         }
         addr86:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(param1))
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            this.effectsHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            if(!(_loc4_ && _loc2_))
            {
               §§push(this.buildNowButton);
               if(_loc3_ || Boolean(this))
               {
                  §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
                  if(_loc3_ || _loc3_)
                  {
                  }
                  this.restrictionFeatureButton.visible = this.restrictionFeatureButton.includeInLayout = false;
                  §§goto(addr80);
               }
               addr73:
               §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
               if(_loc3_)
               {
                  §§goto(addr80);
               }
               addr80:
               if(_loc4_ && _loc3_)
               {
               }
               §§goto(addr114);
            }
            addr105:
            this.setupCenter();
            if(_loc3_ || _loc3_)
            {
               addr114:
               this.updateAll();
               return;
            }
            §§goto(addr80);
         }
         this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
         if(!_loc4_)
         {
            §§goto(addr73);
            §§push(this.buildNowButton);
         }
         §§goto(addr105);
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            dispatchEvent(new Event("effectFeatureClick"));
         }
      }
      
      private function handleBuildClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            dispatchEvent(new Event("buildNow"));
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
         if(_loc3_)
         {
            this._data = param1.bluePrintVO;
            if(_loc3_ || _loc3_)
            {
               this._veryData = param1;
               if(_loc3_)
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      private function updateAll() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.flavorText.text = this._veryData.descriptionVo.descriptionText;
            if(_loc2_)
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(_loc2_ || Boolean(this))
               {
                  if(§§pop() != "")
                  {
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(this.restrictionGfx);
                        if(_loc2_)
                        {
                           addr90:
                           §§push(this._veryData);
                           if(_loc2_)
                           {
                              addr120:
                              addr119:
                              §§push(§§pop().buildableLandVO);
                              if(_loc2_)
                              {
                                 §§push(§§pop().visualLibName);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                    addr226:
                                    §§push(this.costComponent);
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§push("noCosts");
                                       if(_loc2_)
                                       {
                                          §§pop().currentState = §§pop();
                                          if(_loc2_)
                                          {
                                             §§push(this.costComponent);
                                             if(!(_loc1_ && _loc2_))
                                             {
                                                §§pop().invalidateProperties();
                                                if(!_loc1_)
                                                {
                                                   addr282:
                                                   this.effectsList.dataProvider = this._veryData.consequenceVOList;
                                                   if(!_loc1_)
                                                   {
                                                      addr290:
                                                      this.setTooltips();
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                addr270:
                                                §§push("hasCosts");
                                             }
                                             §§goto(addr292);
                                          }
                                          addr274:
                                          §§push(this.costComponent);
                                       }
                                       §§pop().currentState = §§pop();
                                       if(!_loc1_)
                                       {
                                          §§goto(addr274);
                                       }
                                       §§goto(addr292);
                                    }
                                    §§pop().setData(this._veryData.costVOList);
                                    if(_loc2_)
                                    {
                                       §§goto(addr282);
                                    }
                                    §§goto(addr290);
                                 }
                                 addr106:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 addr176:
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(this.restrictionGfx);
                                 }
                                 §§push(this._data);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(§§pop().state);
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                    addr215:
                                    if(§§pop() == BlueprintVo.STATE_BUY_MORE_WITH_RC)
                                    {
                                       if(!(_loc1_ && _loc1_))
                                       {
                                          §§goto(addr226);
                                       }
                                       §§goto(addr292);
                                    }
                                    else
                                    {
                                       §§push(this.costComponent);
                                       if(!(_loc1_ && Boolean(this)))
                                       {
                                          §§goto(addr270);
                                       }
                                    }
                                    §§goto(addr226);
                                 }
                                 §§goto(addr215);
                                 §§push(§§pop().state);
                              }
                              §§pop().toolTip = §§pop().toolTip;
                              if(_loc2_)
                              {
                                 this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                                 if(!(_loc1_ && Boolean(this)))
                                 {
                                    §§push(this.restrictionGroup);
                                    if(!_loc1_)
                                    {
                                       §§push(true);
                                       if(!(_loc1_ && Boolean(this)))
                                       {
                                          §§pop().visible = §§pop();
                                          if(_loc1_ && _loc1_)
                                          {
                                          }
                                       }
                                    }
                                    addr168:
                                    §§pop().visible = §§pop();
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§goto(addr176);
                                    }
                                 }
                                 addr292:
                                 return;
                              }
                              §§goto(addr176);
                              §§push(this._data);
                           }
                           §§push(§§pop().buildableLandVO);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(§§pop().visualName);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§goto(addr106);
                              }
                              §§goto(addr120);
                           }
                           §§goto(addr119);
                        }
                        addr118:
                        §§goto(addr120);
                        §§push(this._veryData.buildableLandVO);
                     }
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr168);
                  §§push(false);
               }
               §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
               if(_loc2_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc2_)
                  {
                     if(!§§pop())
                     {
                        if(!(_loc1_ && _loc1_))
                        {
                           §§pop();
                           if(!_loc1_)
                           {
                              §§goto(addr120);
                           }
                           §§goto(addr282);
                        }
                     }
                  }
               }
               §§goto(addr215);
            }
            §§goto(addr106);
         }
         §§push(this.restrictionGfx);
         if(_loc2_ || Boolean(this))
         {
            §§push(this._veryData);
            if(_loc2_)
            {
               §§goto(addr90);
            }
         }
         §§goto(addr118);
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._veryData = param1;
            if(!_loc3_)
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
         if(!(_loc4_ && _loc2_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc3_ || Boolean(this))
         {
            §§push(this.center);
            if(_loc3_ || _loc3_)
            {
               §§push("tooltipLeftScroll");
               if(_loc3_)
               {
                  §§push(_loc1_);
                  if(_loc3_)
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     addr92:
                     if(!(_loc4_ && _loc2_))
                     {
                        §§push(this.center);
                     }
                     §§push(this._data);
                     if(!_loc4_)
                     {
                        §§push(§§pop().permissionBuyable);
                        if(_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc4_)
                           {
                           }
                           §§goto(addr111);
                        }
                        addr120:
                        if(§§pop())
                        {
                           if(_loc3_ || _loc1_)
                           {
                              §§goto(addr111);
                           }
                           addr119:
                           §§push(!§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc4_ && _loc3_)
                           {
                           }
                           §§goto(addr111);
                        }
                     }
                     §§push(§§pop().locked);
                     if(_loc3_)
                     {
                        §§goto(addr119);
                     }
                     §§goto(addr120);
                  }
                  §§goto(addr75);
               }
               addr67:
               addr75:
               §§pop().setStyle(§§pop(),§§pop());
               if(!(_loc4_ && _loc2_))
               {
                  this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
                  if(!_loc4_)
                  {
                     §§goto(addr92);
                  }
               }
               addr111:
               §§pop();
               if(!_loc4_)
               {
                  §§push(this._data);
               }
               this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
               return;
               §§push(_loc2_);
            }
            §§goto(addr67);
            §§push("tooltipRightScroll");
         }
         this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
         if(_loc4_ && Boolean(this))
         {
         }
         §§goto(addr111);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(!_loc1_)
            {
               this.setupCenter();
               if(_loc2_ || _loc2_)
               {
                  this.setTooltips();
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr42);
            }
         }
         this.updateAll();
         addr42:
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            §§push(this._data);
            if(!(_loc5_ && Boolean(this)))
            {
               §§push(§§pop().state);
               if(_loc4_ || Boolean(this))
               {
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(!_loc5_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc4_)
                        {
                           §§push(this.buildNowButton);
                           if(_loc4_)
                           {
                              §§push(true);
                              if(!(_loc5_ && _loc2_))
                              {
                                 §§pop().enabled = §§pop();
                                 if(!(_loc5_ && _loc3_))
                                 {
                                    addr291:
                                    §§push(this.buildNowButton);
                                    if(_loc4_)
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(_loc4_)
                                       {
                                          §§pop().label = §§pop();
                                          if(_loc5_ && _loc2_)
                                          {
                                          }
                                       }
                                       addr503:
                                       §§push(§§pop() == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                       if(_loc4_)
                                       {
                                          addr508:
                                          §§push(!§§pop());
                                       }
                                    }
                                    §§push("gui_resources_icons");
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§pop().libNameRight = §§pop();
                                       addr510:
                                       if(_loc4_)
                                       {
                                          §§push(this.buildNowButton);
                                          if(_loc4_ || _loc3_)
                                          {
                                             addr223:
                                             §§push(this.buildNowButton);
                                             if(!(_loc5_ && _loc3_))
                                             {
                                                addr235:
                                                var _loc3_:*;
                                                §§pop().libNameLeft = _loc3_ = "";
                                                addr237:
                                                §§push(_loc3_);
                                                if(!_loc5_)
                                                {
                                                   addr240:
                                                   §§pop().imageNameLeft = §§pop();
                                                   addr389:
                                                   if(!(_loc5_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(this._data);
                                                      if(_loc4_ || _loc1_)
                                                      {
                                                      }
                                                      addr345:
                                                      §§push(§§pop().state);
                                                   }
                                                   §§push(this.buildNowButton);
                                                   if(_loc5_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr503);
                                                addr234:
                                                addr233:
                                             }
                                             addr491:
                                             §§push(Boolean(§§pop().enabled));
                                             if(!_loc5_)
                                             {
                                                addr495:
                                                if(§§pop())
                                                {
                                                   if(_loc4_)
                                                   {
                                                      addr499:
                                                      §§pop();
                                                   }
                                                   §§goto(addr508);
                                                }
                                             }
                                          }
                                          addr502:
                                          §§goto(addr503);
                                          §§push(this._data.state);
                                       }
                                       var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                       var _loc2_:* = false;
                                       if(!_loc5_)
                                       {
                                          §§push(this._data);
                                          if(_loc4_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop().permissionBuyable);
                                             if(_loc4_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc4_)
                                                   {
                                                   }
                                                   §§goto(addr572);
                                                }
                                                §§goto(addr561);
                                             }
                                             §§goto(addr553);
                                          }
                                          addr535:
                                          if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                          {
                                             if(!_loc5_)
                                             {
                                                addr553:
                                                _loc2_ = §§pop();
                                                if(_loc4_ || Boolean(_loc3_))
                                                {
                                                   addr561:
                                                   _loc1_.blueprintVO = this._data;
                                                   if(_loc4_ || Boolean(_loc3_))
                                                   {
                                                   }
                                                   §§goto(addr572);
                                                }
                                                addr572:
                                                this.center.data = _loc1_;
                                                return;
                                                §§push(true);
                                             }
                                          }
                                          §§goto(addr561);
                                       }
                                       §§goto(addr535);
                                       §§push(this._data);
                                    }
                                    §§pop().imageNameRight = §§pop();
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§push(this.buildNowButton);
                                       if(_loc4_ || Boolean(this))
                                       {
                                          addr308:
                                          §§push(true);
                                          if(!(_loc5_ && Boolean(this)))
                                          {
                                             §§pop().showSparkle = §§pop();
                                             if(_loc5_)
                                             {
                                             }
                                             §§goto(addr389);
                                          }
                                          addr419:
                                          §§push(§§pop());
                                          if(!_loc5_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!_loc5_)
                                                {
                                                   §§pop();
                                                   if(_loc4_ || Boolean(this))
                                                   {
                                                      addr433:
                                                      §§push(this._data);
                                                      if(_loc4_)
                                                      {
                                                         §§push(§§pop().locked);
                                                         if(_loc4_ || _loc2_)
                                                         {
                                                            addr445:
                                                            §§push(!§§pop());
                                                            if(_loc4_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr495);
                                                      }
                                                      §§goto(addr502);
                                                   }
                                                   addr455:
                                                   §§push(this._data);
                                                   if(_loc4_ || Boolean(_loc1_))
                                                   {
                                                      §§push(§§pop().userCanAfford);
                                                      if(!_loc5_)
                                                      {
                                                         §§push(!§§pop());
                                                         if(!(_loc5_ && Boolean(_loc3_)))
                                                         {
                                                            addr475:
                                                            §§push(§§pop());
                                                            if(_loc5_)
                                                            {
                                                            }
                                                            §§goto(addr495);
                                                         }
                                                      }
                                                      §§goto(addr499);
                                                   }
                                                   §§goto(addr502);
                                                }
                                             }
                                             §§pop().enabled = §§pop();
                                             if(!_loc5_)
                                             {
                                                addr451:
                                                §§push(this.buildNowButton);
                                                if(!_loc5_)
                                                {
                                                   §§goto(addr455);
                                                }
                                                §§goto(addr502);
                                             }
                                             §§goto(addr510);
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc5_)
                                             {
                                                §§pop();
                                                if(_loc5_ && _loc2_)
                                                {
                                                }
                                                §§goto(addr502);
                                             }
                                             §§goto(addr499);
                                          }
                                          §§goto(addr495);
                                       }
                                    }
                                 }
                                 §§push(this.buildNowButton);
                                 if(!_loc5_)
                                 {
                                    §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                    if(!_loc5_)
                                    {
                                       §§pop().toolTip = §§pop();
                                       if(!(_loc5_ && Boolean(this)))
                                       {
                                          §§push(this.buildNowButton);
                                          if(!_loc5_)
                                          {
                                             §§push("button_icon_build");
                                             if(_loc4_)
                                             {
                                                §§pop().imageNameLeft = §§pop();
                                                if(_loc4_)
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(_loc4_)
                                                   {
                                                      §§push("gui_popups_paperPopup");
                                                      if(_loc4_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                      addr361:
                                                      §§pop().imageNameRight = §§pop();
                                                      if(_loc5_ && Boolean(_loc1_))
                                                      {
                                                      }
                                                      §§goto(addr451);
                                                   }
                                                   addr288:
                                                   §§push("dd_button_icon");
                                                   if(_loc4_)
                                                   {
                                                      §§goto(addr291);
                                                   }
                                                   §§goto(addr361);
                                                }
                                                addr199:
                                                §§push(this.buildNowButton);
                                                if(!_loc5_)
                                                {
                                                   §§goto(addr291);
                                                }
                                             }
                                             §§pop().libNameLeft = §§pop();
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§push(this.buildNowButton);
                                                if(_loc4_)
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(!_loc5_)
                                                   {
                                                      §§push("");
                                                      if(_loc4_)
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc4_)
                                                         {
                                                            _loc3_ = §§pop();
                                                            if(!_loc5_)
                                                            {
                                                               §§pop().libNameRight = §§pop();
                                                               if(!_loc5_)
                                                               {
                                                                  §§push(_loc3_);
                                                                  if(_loc4_)
                                                                  {
                                                                     if(_loc4_)
                                                                     {
                                                                        §§pop().imageNameRight = §§pop();
                                                                        if(_loc4_)
                                                                        {
                                                                        }
                                                                        §§goto(addr510);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr191:
                                                                        §§pop().label = §§pop();
                                                                        if(_loc5_ && Boolean(_loc1_))
                                                                        {
                                                                        }
                                                                     }
                                                                     addr402:
                                                                     §§push(this.buildNowButton);
                                                                     if(!(_loc5_ && Boolean(_loc1_)))
                                                                     {
                                                                        addr411:
                                                                        §§push(this.buildNowButton);
                                                                        if(!_loc5_)
                                                                        {
                                                                           §§push(Boolean(§§pop().enabled));
                                                                           if(_loc4_)
                                                                           {
                                                                              §§goto(addr419);
                                                                           }
                                                                           §§goto(addr475);
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr237);
                                                            }
                                                            §§goto(addr235);
                                                         }
                                                         §§goto(addr234);
                                                      }
                                                      §§goto(addr233);
                                                   }
                                                   §§goto(addr491);
                                                }
                                             }
                                             §§goto(addr199);
                                          }
                                          §§goto(addr223);
                                       }
                                       §§push(this.buildNowButton);
                                       if(!(_loc5_ && Boolean(_loc3_)))
                                       {
                                          §§push(false);
                                          if(_loc4_ || Boolean(_loc3_))
                                          {
                                             §§pop().showSparkle = §§pop();
                                             if(_loc4_)
                                             {
                                                §§goto(addr389);
                                             }
                                             §§goto(addr402);
                                          }
                                       }
                                    }
                                    §§goto(addr240);
                                 }
                                 addr184:
                                 §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                                 if(!_loc5_)
                                 {
                                    §§goto(addr191);
                                 }
                                 §§goto(addr240);
                              }
                              §§pop().showPlus = §§pop();
                              §§goto(addr510);
                           }
                           addr489:
                           §§goto(addr223);
                           §§push(this.buildNowButton);
                        }
                        §§push(this.buildNowButton);
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                           if(!_loc5_)
                           {
                              §§pop().toolTip = §§pop();
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§goto(addr191);
                              }
                              else
                              {
                                 addr356:
                                 §§push(this.buildNowButton);
                                 if(_loc4_)
                                 {
                                    §§goto(addr361);
                                    §§push("layer_cc_icon");
                                 }
                              }
                              §§goto(addr433);
                           }
                           addr399:
                           §§pop().toolTip = §§pop();
                           if(_loc4_)
                           {
                              §§goto(addr402);
                           }
                           §§goto(addr451);
                        }
                        §§goto(addr489);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           §§push(true);
                           if(_loc4_ || Boolean(_loc1_))
                           {
                              §§pop().enabled = §§pop();
                              if(_loc5_)
                              {
                              }
                              addr272:
                              §§push(this.buildNowButton);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§goto(addr288);
                              }
                              §§goto(addr308);
                           }
                           §§goto(addr445);
                        }
                     }
                     §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                     if(!_loc5_)
                     {
                        §§goto(addr399);
                     }
                     §§goto(addr503);
                  }
                  addr269:
                  if(§§pop() == §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§goto(addr272);
                     }
                  }
                  else
                  {
                     §§goto(addr345);
                     §§push(this._data);
                  }
                  §§goto(addr402);
               }
               addr348:
               if(§§pop() == BlueprintVo.STATE_PERMISSION_AVAILABLE)
               {
                  if(_loc4_ || Boolean(_loc1_))
                  {
                     §§goto(addr356);
                  }
               }
               §§goto(addr402);
            }
            §§push(§§pop().state);
            if(_loc4_ || _loc2_)
            {
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(!_loc5_)
               {
                  §§goto(addr269);
               }
            }
            §§goto(addr348);
         }
         §§push(this.buildNowButton);
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            §§goto(addr184);
         }
         §§goto(addr411);
      }
      
      private function _ArchitectTemplate_Special_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 25;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr74);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || _loc2_)
         {
            _loc1_.top = -9;
            if(!_loc2_)
            {
               §§goto(addr74);
            }
            addr74:
            _loc1_.mxmlContent = [this._ArchitectTemplate_Special_LocaLabel1_i()];
            if(!_loc2_)
            {
               addr81:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            addr89:
            return _loc1_;
         }
         §§goto(addr81);
      }
      
      private function _ArchitectTemplate_Special_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxWidth = 690;
            if(_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc2_)
                  {
                  }
                  addr73:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr78:
                     this.flavorText = _loc1_;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        BindingManager.executeBindings(this,"flavorText",this.flavorText);
                     }
                  }
               }
            }
            _loc1_.id = "flavorText";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr73);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 240;
            if(_loc2_)
            {
               _loc1_.height = 300;
               if(_loc2_)
               {
                  _loc1_.left = 4;
                  if(_loc2_)
                  {
                     _loc1_.bottom = 10;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr80);
               }
               §§goto(addr67);
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_Special_BuildingCostComponent1_i(),this._ArchitectTemplate_Special_StickyNoteComponent1_i()];
            if(_loc2_)
            {
               addr67:
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr80);
            }
         }
         _loc1_.document = this;
         addr80:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = 0;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr67);
            }
         }
         _loc1_.height = 115;
         if(!_loc2_)
         {
            _loc1_.id = "costComponent";
            if(_loc3_ || _loc3_)
            {
               §§goto(addr67);
            }
         }
         addr67:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr110);
            }
            §§goto(addr104);
         }
         this.costComponent = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr104:
            BindingManager.executeBindings(this,"costComponent",this.costComponent);
            §§goto(addr110);
         }
         addr110:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.bottom = 28;
               if(_loc3_)
               {
                  _loc1_.height = 126;
                  if(!_loc2_)
                  {
                     _loc1_.tapeLeft = true;
                     if(_loc3_)
                     {
                        _loc1_.tapeRight = true;
                        if(_loc3_)
                        {
                           _loc1_.visible = false;
                           if(!_loc2_)
                           {
                              _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Special_Array4_c);
                              if(!_loc2_)
                              {
                                 _loc1_.id = "restrictionGroup";
                                 if(_loc2_ && _loc2_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr118);
                        }
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                     addr107:
                     this.restrictionGroup = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr118);
                  }
               }
            }
            §§goto(addr112);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr107);
         }
         addr112:
         BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
         addr118:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_Array4_c() : Array
      {
         return [this._ArchitectTemplate_Special_DynamicImageButton1_i(),this._ArchitectTemplate_Special_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_Special_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_)
            {
               _loc1_.right = 8;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.top = -10;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
                     if(_loc2_)
                     {
                     }
                  }
                  addr86:
                  this.restrictionFeatureButton = _loc1_;
                  if(_loc3_)
                  {
                     addr91:
                     BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
                  }
                  §§goto(addr97);
               }
               _loc1_.id = "restrictionFeatureButton";
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               addr97:
               return _loc1_;
            }
            §§goto(addr86);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr86);
         }
         §§goto(addr91);
      }
      
      public function __restrictionFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleRestrictionFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_Special_VGroup1_c() : VGroup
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
               if(_loc3_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Special_PostitHeaderComponent1_i(),this._ArchitectTemplate_Special_HGroup2_c()];
         if(!(_loc2_ && _loc2_))
         {
            addr68:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr78);
               }
            }
            §§goto(addr78);
         }
         addr78:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "restrictionHeader";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr69:
                     BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
                  }
               }
            }
            this.restrictionHeader = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr69);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalAlign = "left";
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Special_BriskImageDynaLib1_i(),this._ArchitectTemplate_Special_LocaLabel2_i()];
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
         }
         _loc1_.id = "restrictionGfx";
         if(!(_loc2_ && Boolean(this)))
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
            this.restrictionGfx = _loc1_;
            if(_loc3_ || _loc2_)
            {
               BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
            }
         }
         addr90:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!_loc2_)
            {
               _loc1_.id = "restrictionName";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr85);
                  }
               }
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr74:
            this.restrictionName = _loc1_;
            if(!_loc2_)
            {
               addr79:
               BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _ArchitectTemplate_Special_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.left = 240;
            if(_loc3_)
            {
               _loc1_.right = 220;
               if(_loc3_)
               {
                  _loc1_.height = 300;
                  if(_loc3_)
                  {
                     _loc1_.bottom = 15;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.verticalAlign = "top";
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.horizontalAlign = "center";
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr93:
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr101);
                  }
                  §§goto(addr98);
               }
               _loc1_.gap = 15;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr98);
            }
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Special_DetailsCenterComponent1_i(),this._ArchitectTemplate_Special_MultistateButton1_i()];
         if(!_loc2_)
         {
            §§goto(addr93);
         }
         addr98:
         _loc1_.document = this;
         addr101:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "center";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr74);
               }
            }
            this.center = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr74);
         }
         BindingManager.executeBindings(this,"center",this.center);
         addr74:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(!_loc2_)
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(!_loc2_)
                  {
                     _loc1_.id = "buildNowButton";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr85);
                  }
                  §§goto(addr79);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr74:
            this.buildNowButton = _loc1_;
            if(_loc3_)
            {
               addr79:
               BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
               §§goto(addr85);
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _ArchitectTemplate_Special_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 220;
            if(_loc2_ && _loc2_)
            {
            }
            addr76:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr81:
                  _loc1_.document = this;
               }
            }
            §§goto(addr84);
         }
         _loc1_.height = 300;
         if(_loc3_ || _loc2_)
         {
            _loc1_.right = -4;
            if(_loc3_)
            {
               _loc1_.bottom = 10;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr81);
            }
            addr84:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Special_StickyNoteComponent2_c()];
         if(_loc2_)
         {
         }
         §§goto(addr76);
      }
      
      private function _ArchitectTemplate_Special_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 150;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr92);
            }
         }
         _loc1_.bottom = 120;
         if(_loc3_ || _loc2_)
         {
            _loc1_.tapeTop = true;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.right = 15;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr97);
            }
            §§goto(addr92);
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Special_Array9_c);
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr92);
         }
         addr92:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr97:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_Array9_c() : Array
      {
         return [this._ArchitectTemplate_Special_VGroup3_i(),this._ArchitectTemplate_Special_DynamicImageButton2_i()];
      }
      
      private function _ArchitectTemplate_Special_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.paddingTop = 5;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Special_PostitHeaderComponent2_i(),this._ArchitectTemplate_Special_HGroup3_c()];
                  if(!_loc3_)
                  {
                     _loc1_.id = "effectsGroup";
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr82:
                     _loc1_.document = this;
                     if(!_loc3_)
                     {
                        addr87:
                        this.effectsGroup = _loc1_;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr82);
                  }
               }
               §§goto(addr87);
            }
            BindingManager.executeBindings(this,"effectsGroup",this.effectsGroup);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.id = "effectsHeader";
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        addr73:
                        BindingManager.executeBindings(this,"effectsHeader",this.effectsHeader);
                     }
                  }
               }
            }
            this.effectsHeader = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr73);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.paddingTop = 10;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr75);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Special_List1_i()];
         if(_loc2_ || _loc2_)
         {
            addr75:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr83);
         }
         addr83:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_)
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Special_ClassFactory1_c();
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.setStyle("skinClass",ArchitectImageValueSkin);
               if(_loc2_ || _loc2_)
               {
               }
               addr53:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr70:
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  addr85:
                  BindingManager.executeBindings(this,"effectsList",this.effectsList);
               }
               this.effectsList = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr85);
               }
            }
            _loc1_.id = "effectsList";
            if(!_loc3_)
            {
               §§goto(addr53);
            }
            §§goto(addr70);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.generator = ArchitectImageValueItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Special_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc2_)
            {
               _loc1_.right = 0;
               if(!_loc3_)
               {
                  _loc1_.top = -10;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.addEventListener("click",this.__effectFeatureButton_click);
                     if(_loc2_)
                     {
                        _loc1_.id = "effectFeatureButton";
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr95:
               BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
               §§goto(addr101);
            }
            addr68:
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr85);
            }
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr68);
            }
         }
         addr85:
         this.effectFeatureButton = _loc1_;
         if(_loc2_ || Boolean(this))
         {
         }
         addr101:
         return _loc1_;
      }
      
      public function __effectFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleEffectFeatureClick();
         }
      }
      
      public function ___ArchitectTemplate_Special_Group1_creationComplete(param1:FlexEvent) : void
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._597326554buildNowButton;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._597326554buildNowButton = param1;
                  if(_loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1364013995center = param1;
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
         addr68:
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
               if(_loc3_ || _loc3_)
               {
                  this._1253508016costComponent = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr59);
            }
         }
         addr67:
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
               if(!(_loc3_ && _loc3_))
               {
                  this._1768900535effectFeatureButton = param1;
                  if(!(_loc3_ && Boolean(param1)))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsGroup() : VGroup
      {
         return this._490397341effectsGroup;
      }
      
      public function set effectsGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._490397341effectsGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._490397341effectsGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsGroup",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsHeader() : PostitHeaderComponent
      {
         return this._1961361873effectsHeader;
      }
      
      public function set effectsHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1961361873effectsHeader;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1961361873effectsHeader = param1;
                  if(_loc3_ && Boolean(_loc2_))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsHeader",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsList() : List
      {
         return this._1678527680effectsList;
      }
      
      public function set effectsList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1678527680effectsList;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1678527680effectsList = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsList",_loc2_,param1));
         addr72:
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
               if(_loc4_ || Boolean(this))
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
            }
         }
         addr63:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._188635812restrictionFeatureButton = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionFeatureButton",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._294445069restrictionGfx = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._505777645restrictionGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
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
                  this._1516951929restrictionHeader = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._538066039restrictionName = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

