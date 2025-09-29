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
   
   public class ArchitectTemplate_Powerplant extends Group
   {
      public static const NAME:String = "ArchitectTemplate_Powerplant";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "ArchitectTemplate_Powerplant";
      }
      
      private var _597326554buildNowButton:MultistateButton;
      
      private var _1364013995center:DetailsCenterComponent;
      
      private var _1976000313constructionStepsComponent:BuildingConstructionStepsComponent;
      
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
      
      public function ArchitectTemplate_Powerplant()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr56);
            }
            this.percentWidth = 100;
            if(_loc2_ || _loc1_)
            {
               §§goto(addr56);
            }
            §§goto(addr91);
         }
         this.mxmlContent = [this._ArchitectTemplate_Powerplant_HGroup1_c(),this._ArchitectTemplate_Powerplant_Group2_c(),this._ArchitectTemplate_Powerplant_VGroup2_c(),this._ArchitectTemplate_Powerplant_Group3_c()];
         if(_loc2_ || _loc2_)
         {
            addr91:
            this.addEventListener("creationComplete",this.___ArchitectTemplate_Powerplant_Group1_creationComplete);
            §§goto(addr56);
         }
         addr56:
         this.percentHeight = 100;
         if(_loc1_ && _loc2_)
         {
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            this.effectsHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            if(_loc4_ || _loc2_)
            {
               §§push(this.buildNowButton);
               if(_loc4_ || _loc3_)
               {
                  §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
                  if(!(_loc3_ && _loc2_))
                  {
                     this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
                     if(!_loc3_)
                     {
                        §§push(this.buildNowButton);
                     }
                  }
               }
               §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
               if(_loc4_ || Boolean(param1))
               {
                  this.restrictionFeatureButton.visible = this.restrictionFeatureButton.includeInLayout = false;
                  if(_loc4_)
                  {
                  }
               }
            }
            this.setupCenter();
            if(_loc3_)
            {
            }
            §§goto(addr112);
         }
         this.updateAll();
         addr112:
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event("effectFeatureClick"));
         }
      }
      
      private function handleBuildClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            dispatchEvent(new Event("buildNow"));
         }
      }
      
      private function handleRestrictionFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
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
            if(_loc3_)
            {
               this._veryData = param1;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr46);
         }
         invalidateProperties();
         addr46:
      }
      
      private function updateAll() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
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
            if(_loc2_)
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(!_loc1_)
               {
                  if(§§pop() != "")
                  {
                     addr139:
                     if(_loc2_)
                     {
                        §§push(this.restrictionGfx);
                        if(!(_loc1_ && _loc2_))
                        {
                           addr125:
                           §§push(this._veryData);
                           if(!_loc1_)
                           {
                              §§push(§§pop().buildableLandVO);
                              if(_loc2_ || _loc1_)
                              {
                                 §§push(§§pop().visualLibName);
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(!(_loc1_ && _loc1_))
                                    {
                                       §§push(this.restrictionGfx);
                                       if(_loc2_ || _loc1_)
                                       {
                                          §§push(this._veryData);
                                          if(_loc2_ || _loc2_)
                                          {
                                             §§push(§§pop().buildableLandVO);
                                             if(!(_loc1_ && Boolean(this)))
                                             {
                                                §§push(§§pop().visualName);
                                                if(_loc1_ && _loc1_)
                                                {
                                                }
                                                addr127:
                                                §§pop().toolTip = §§pop();
                                                if(_loc2_)
                                                {
                                                }
                                                addr161:
                                                §§push(this._data);
                                                if(_loc2_ || _loc2_)
                                                {
                                                   §§push(§§pop().state);
                                                   if(_loc1_ && _loc1_)
                                                   {
                                                   }
                                                   addr209:
                                                   addr211:
                                                   §§push(§§pop() == BlueprintVo.STATE_BUY_MORE_WITH_RC);
                                                   if(!_loc1_)
                                                   {
                                                      addr214:
                                                      if(§§pop())
                                                      {
                                                         if(_loc2_ || _loc2_)
                                                         {
                                                            §§push(this.costComponent);
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                               §§push("noCosts");
                                                               if(!_loc1_)
                                                               {
                                                                  §§pop().currentState = §§pop();
                                                                  if(_loc1_ && _loc1_)
                                                                  {
                                                                  }
                                                                  §§goto(addr361);
                                                               }
                                                               §§goto(addr359);
                                                            }
                                                            else
                                                            {
                                                               addr259:
                                                               §§push("hasCosts");
                                                            }
                                                            §§pop().currentState = §§pop();
                                                            if(!_loc1_)
                                                            {
                                                               §§push(this.costComponent);
                                                            }
                                                            addr359:
                                                            this.setTooltips();
                                                            §§goto(addr361);
                                                         }
                                                         this.constructionStepsComponent.setData(this._veryData.materialVOList);
                                                         addr326:
                                                         if(!(_loc1_ && Boolean(this)))
                                                         {
                                                            §§goto(addr346);
                                                         }
                                                         §§goto(addr359);
                                                      }
                                                      else
                                                      {
                                                         §§push(this.costComponent);
                                                         if(!_loc1_)
                                                         {
                                                            §§goto(addr259);
                                                         }
                                                      }
                                                      §§pop().setData(this._veryData.costVOList);
                                                      addr287:
                                                      if(_loc2_ || _loc1_)
                                                      {
                                                         addr276:
                                                         §§push(this._data);
                                                      }
                                                      §§push(this.constructionStepsComponent);
                                                      if(_loc2_ || Boolean(this))
                                                      {
                                                         §§push("noSteps");
                                                         if(_loc2_)
                                                         {
                                                            §§pop().currentState = §§pop();
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                               addr307:
                                                               addr346:
                                                               this.effectsList.dataProvider = this._veryData.consequenceVOList;
                                                               if(_loc1_ && _loc2_)
                                                               {
                                                               }
                                                               §§goto(addr361);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr318:
                                                            §§pop().currentState = §§pop();
                                                            if(!(_loc1_ && _loc1_))
                                                            {
                                                               §§goto(addr326);
                                                            }
                                                         }
                                                         §§goto(addr361);
                                                      }
                                                      §§goto(addr326);
                                                   }
                                                   addr279:
                                                   if(!§§pop())
                                                   {
                                                      if(!(_loc1_ && Boolean(this)))
                                                      {
                                                         §§goto(addr287);
                                                      }
                                                      §§goto(addr307);
                                                   }
                                                   else
                                                   {
                                                      §§push(this.constructionStepsComponent);
                                                      if(_loc2_ || _loc2_)
                                                      {
                                                         §§goto(addr318);
                                                         §§push("hasSteps");
                                                      }
                                                   }
                                                   §§goto(addr326);
                                                }
                                                §§goto(addr279);
                                                §§push(§§pop().hasConstructionSteps);
                                                addr154:
                                             }
                                          }
                                       }
                                    }
                                 }
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§push(this.restrictionGfx);
                                 }
                                 §§goto(addr346);
                              }
                              addr126:
                              §§goto(addr127);
                              §§push(§§pop().toolTip);
                           }
                           §§goto(addr126);
                           §§push(§§pop().buildableLandVO);
                        }
                        §§goto(addr125);
                        §§push(this._veryData);
                     }
                     §§push(this.restrictionGroup);
                     if(!_loc1_)
                     {
                        §§push(true);
                        if(!(_loc1_ && _loc2_))
                        {
                           §§pop().visible = §§pop();
                           if(!_loc1_)
                           {
                              §§goto(addr154);
                           }
                           addr361:
                           return;
                        }
                        addr254:
                        §§goto(addr276);
                     }
                     addr158:
                     §§pop().visible = §§pop();
                     if(!_loc1_)
                     {
                        §§goto(addr161);
                     }
                     §§goto(addr254);
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr158);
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
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(this._data);
                              if(_loc2_)
                              {
                                 §§goto(addr209);
                                 §§push(§§pop().state);
                              }
                              §§goto(addr127);
                           }
                           §§goto(addr276);
                        }
                     }
                     §§goto(addr214);
                  }
                  §§goto(addr209);
               }
               §§goto(addr211);
            }
            §§push(this.costComponent);
            if(!(_loc1_ && _loc2_))
            {
               §§pop().invalidateProperties();
               if(!_loc1_)
               {
                  §§goto(addr254);
               }
               §§goto(addr307);
            }
            else
            {
               §§goto(addr214);
            }
         }
         this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
         if(_loc2_)
         {
            §§goto(addr139);
         }
         §§goto(addr346);
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._veryData = param1;
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr27);
         }
         invalidateProperties();
         addr27:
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
         if(_loc3_ || _loc1_)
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
         if(_loc3_ || _loc3_)
         {
            §§push(this.center);
            if(!_loc4_)
            {
               §§push("tooltipLeftScroll");
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(_loc1_);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     §§goto(addr181);
                  }
                  addr78:
                  §§pop().setStyle(§§pop(),§§pop());
                  if(_loc4_ && _loc2_)
                  {
                  }
                  addr102:
                  §§push(this._data);
                  if(_loc3_ || _loc1_)
                  {
                     addr162:
                     §§push(§§pop().permissionBuyable);
                     if(_loc3_ || _loc1_)
                     {
                        §§push(§§pop());
                        if(!(_loc4_ && Boolean(this)))
                        {
                           if(§§pop())
                           {
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§pop();
                                 addr165:
                                 if(!(_loc4_ && _loc1_))
                                 {
                                    §§push(this._data);
                                 }
                                 this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
                                 if(_loc3_)
                                 {
                                    this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
                                 }
                                 §§goto(addr181);
                              }
                              addr161:
                              §§push(!§§pop());
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                        }
                        addr181:
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(this.center);
                        }
                        return;
                     }
                     §§goto(addr165);
                  }
                  §§push(§§pop().locked);
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr161);
                  }
                  §§goto(addr162);
               }
               addr77:
               §§goto(addr78);
               §§push(_loc2_);
            }
            §§goto(addr77);
            §§push("tooltipRightScroll");
         }
         this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
         if(!_loc4_)
         {
            §§goto(addr102);
         }
         §§goto(addr165);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.commitProperties();
            if(_loc1_)
            {
               this.setupCenter();
               if(_loc2_)
               {
               }
            }
            §§goto(addr46);
         }
         this.setTooltips();
         if(!(_loc2_ && _loc1_))
         {
            this.updateAll();
         }
         addr46:
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || _loc2_)
         {
            §§push(this._data);
            if(_loc5_ || Boolean(this))
            {
               §§push(§§pop().state);
               if(_loc5_ || _loc2_)
               {
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(!_loc4_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(this.buildNowButton);
                           if(!_loc4_)
                           {
                              §§push(true);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop().enabled = §§pop();
                                 if(!_loc4_)
                                 {
                                    §§push(this.buildNowButton);
                                    if(!(_loc4_ && _loc1_))
                                    {
                                       addr370:
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(_loc5_)
                                       {
                                          §§pop().label = §§pop();
                                          if(_loc5_ || Boolean(this))
                                          {
                                             §§push(this.buildNowButton);
                                             if(_loc5_)
                                             {
                                                §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   §§pop().toolTip = §§pop();
                                                   if(!_loc4_)
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(_loc5_ || _loc2_)
                                                      {
                                                      }
                                                      addr259:
                                                      §§push(this.buildNowButton);
                                                      if(_loc5_ || _loc2_)
                                                      {
                                                         addr271:
                                                         var _loc3_:*;
                                                         §§pop().libNameLeft = _loc3_ = "";
                                                         addr273:
                                                         §§push(_loc3_);
                                                         if(_loc5_)
                                                         {
                                                            addr276:
                                                            §§pop().imageNameLeft = §§pop();
                                                            if(!(_loc4_ && Boolean(_loc3_)))
                                                            {
                                                               addr284:
                                                               §§push(this._data);
                                                               if(!(_loc4_ && _loc2_))
                                                               {
                                                                  §§push(§§pop().state);
                                                                  if(!(_loc4_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
                                                                     if(_loc4_)
                                                                     {
                                                                     }
                                                                     addr379:
                                                                     if(§§pop() == §§pop())
                                                                     {
                                                                        if(_loc5_ || _loc1_)
                                                                        {
                                                                           addr387:
                                                                           addr409:
                                                                           §§push(this.buildNowButton);
                                                                           if(!(_loc4_ && Boolean(this)))
                                                                           {
                                                                              addr397:
                                                                              §§pop().imageNameRight = "layer_cc_icon";
                                                                              if(_loc5_)
                                                                              {
                                                                                 §§push(this.buildNowButton);
                                                                                 if(_loc4_ && Boolean(_loc3_))
                                                                                 {
                                                                                 }
                                                                                 addr535:
                                                                                 §§push(this.buildNowButton);
                                                                              }
                                                                           }
                                                                           §§push(false);
                                                                           if(_loc5_ || Boolean(_loc3_))
                                                                           {
                                                                           }
                                                                           addr550:
                                                                           §§pop();
                                                                           addr554:
                                                                           §§push(this._data.state == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                                           if(!_loc4_)
                                                                           {
                                                                              addr559:
                                                                              §§push(!§§pop());
                                                                           }
                                                                           §§pop().showPlus = §§pop();
                                                                        }
                                                                        addr420:
                                                                        §§push(this.buildNowButton);
                                                                        if(!(_loc4_ && _loc2_))
                                                                        {
                                                                           addr429:
                                                                           §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                                                           if(!(_loc4_ && Boolean(this)))
                                                                           {
                                                                              addr440:
                                                                              §§pop().toolTip = §§pop();
                                                                              if(_loc4_)
                                                                              {
                                                                              }
                                                                           }
                                                                           §§goto(addr554);
                                                                        }
                                                                        §§goto(addr535);
                                                                     }
                                                                     addr443:
                                                                     §§push(this.buildNowButton);
                                                                     if(_loc5_ || _loc2_)
                                                                     {
                                                                     }
                                                                     §§push(this._data);
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§push(§§pop().locked);
                                                                        if(_loc5_)
                                                                        {
                                                                           §§push(!§§pop());
                                                                           if(_loc5_ || _loc2_)
                                                                           {
                                                                           }
                                                                           §§goto(addr559);
                                                                        }
                                                                        addr494:
                                                                        §§pop().enabled = §§pop();
                                                                        if(!(_loc4_ && _loc1_))
                                                                        {
                                                                           addr502:
                                                                           §§push(this.buildNowButton);
                                                                           if(!_loc4_)
                                                                           {
                                                                              §§push(this._data);
                                                                              if(!_loc4_)
                                                                              {
                                                                                 §§push(§§pop().userCanAfford);
                                                                                 if(!(_loc4_ && _loc1_))
                                                                                 {
                                                                                    §§push(!§§pop());
                                                                                    if(!(_loc4_ && _loc2_))
                                                                                    {
                                                                                       addr542:
                                                                                       §§push(§§pop());
                                                                                       if(_loc5_)
                                                                                       {
                                                                                          if(§§pop())
                                                                                          {
                                                                                             if(_loc5_)
                                                                                             {
                                                                                                addr532:
                                                                                                §§pop();
                                                                                                if(_loc5_)
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr554);
                                                                                             }
                                                                                             §§goto(addr550);
                                                                                          }
                                                                                          addr541:
                                                                                          §§push(§§pop());
                                                                                       }
                                                                                       if(§§pop())
                                                                                       {
                                                                                          if(!(_loc4_ && _loc1_))
                                                                                          {
                                                                                             §§goto(addr550);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr559);
                                                                                 }
                                                                                 §§goto(addr550);
                                                                              }
                                                                           }
                                                                           §§goto(addr535);
                                                                        }
                                                                     }
                                                                     §§goto(addr550);
                                                                  }
                                                               }
                                                            }
                                                            addr330:
                                                            §§push(this.buildNowButton);
                                                            if(!(_loc4_ && Boolean(_loc3_)))
                                                            {
                                                               §§push(true);
                                                               if(!_loc4_)
                                                               {
                                                                  §§pop().showSparkle = §§pop();
                                                                  if(!(_loc4_ && _loc2_))
                                                                  {
                                                                     addr350:
                                                                     §§push(this.buildNowButton);
                                                                     if(_loc4_ && _loc2_)
                                                                     {
                                                                     }
                                                                     §§goto(addr550);
                                                                  }
                                                               }
                                                               §§goto(addr532);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr429);
                                                            }
                                                         }
                                                         addr270:
                                                         addr269:
                                                      }
                                                      §§push(Boolean(§§pop().enabled));
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr541);
                                                      }
                                                      §§goto(addr550);
                                                   }
                                                }
                                                addr227:
                                                §§pop().label = §§pop();
                                                if(_loc5_)
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(!(_loc4_ && Boolean(_loc3_)))
                                                   {
                                                      §§push("gui_resources_icons");
                                                      if(_loc5_ || _loc1_)
                                                      {
                                                         addr247:
                                                         §§pop().libNameRight = §§pop();
                                                         if(_loc5_)
                                                         {
                                                            §§push(this.buildNowButton);
                                                            if(!(_loc4_ && Boolean(this)))
                                                            {
                                                               §§goto(addr259);
                                                            }
                                                            §§goto(addr429);
                                                         }
                                                         §§goto(addr350);
                                                      }
                                                      §§goto(addr397);
                                                   }
                                                   §§goto(addr535);
                                                }
                                                §§goto(addr284);
                                             }
                                             §§push("button_icon_build");
                                             if(!_loc4_)
                                             {
                                                §§pop().imageNameLeft = §§pop();
                                                if(!(_loc4_ && _loc1_))
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(!(_loc4_ && Boolean(_loc3_)))
                                                   {
                                                      §§push("gui_popups_paperPopup");
                                                      if(!(_loc4_ && _loc1_))
                                                      {
                                                         §§pop().libNameLeft = §§pop();
                                                         if(!(_loc4_ && _loc2_))
                                                         {
                                                            §§push(this.buildNowButton);
                                                            if(_loc5_ || Boolean(this))
                                                            {
                                                            }
                                                            §§goto(addr535);
                                                         }
                                                         §§goto(addr387);
                                                      }
                                                      §§goto(addr247);
                                                   }
                                                   §§goto(addr409);
                                                }
                                                addr190:
                                                §§goto(addr443);
                                             }
                                             addr327:
                                             §§pop().imageNameRight = §§pop();
                                             if(!_loc4_)
                                             {
                                                §§goto(addr330);
                                             }
                                             §§goto(addr502);
                                          }
                                          addr561:
                                          var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                          var _loc2_:* = false;
                                          if(!_loc4_)
                                          {
                                             §§push(this._data);
                                             if(_loc5_)
                                             {
                                                §§push(§§pop().permissionBuyable);
                                                if(_loc5_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc4_ && Boolean(_loc1_))
                                                      {
                                                      }
                                                      §§goto(addr627);
                                                   }
                                                   §§goto(addr612);
                                                }
                                                §§goto(addr609);
                                             }
                                             addr586:
                                             if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                             {
                                                if(_loc5_ || _loc2_)
                                                {
                                                   addr609:
                                                   _loc2_ = §§pop();
                                                   if(_loc5_)
                                                   {
                                                      addr612:
                                                      _loc1_.blueprintVO = this._data;
                                                      if(!(_loc4_ && _loc2_))
                                                      {
                                                         this.center.data = _loc1_;
                                                      }
                                                      §§goto(addr627);
                                                   }
                                                   addr627:
                                                   return;
                                                   §§push(true);
                                                }
                                                §§goto(addr627);
                                             }
                                             §§goto(addr612);
                                          }
                                          §§goto(addr586);
                                          §§push(this._data);
                                       }
                                       §§pop().toolTip = §§pop();
                                       if(_loc5_)
                                       {
                                       }
                                       §§goto(addr561);
                                    }
                                    §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§goto(addr370);
                                    }
                                    §§goto(addr387);
                                 }
                                 §§goto(addr443);
                              }
                              §§pop().showSparkle = §§pop();
                              if(!_loc4_)
                              {
                                 §§goto(addr420);
                              }
                              §§goto(addr443);
                           }
                           §§push(this.buildNowButton);
                           if(!_loc4_)
                           {
                              §§push("");
                              if(_loc5_ || Boolean(this))
                              {
                                 §§push(§§pop());
                                 if(!_loc4_)
                                 {
                                    _loc3_ = §§pop();
                                    if(!(_loc4_ && Boolean(_loc3_)))
                                    {
                                       §§pop().libNameRight = §§pop();
                                       if(_loc5_)
                                       {
                                          §§push(_loc3_);
                                          if(_loc5_)
                                          {
                                             if(_loc5_)
                                             {
                                                §§pop().imageNameRight = §§pop();
                                                if(!_loc4_)
                                                {
                                                   §§goto(addr190);
                                                }
                                                §§goto(addr561);
                                             }
                                             §§goto(addr276);
                                          }
                                       }
                                       §§goto(addr273);
                                    }
                                    §§goto(addr271);
                                 }
                                 §§goto(addr270);
                              }
                              §§goto(addr269);
                           }
                           §§goto(addr259);
                        }
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(!_loc4_)
                        {
                           §§push(true);
                           if(_loc5_ || Boolean(_loc1_))
                           {
                              §§pop().enabled = §§pop();
                              if(_loc5_ || Boolean(_loc3_))
                              {
                              }
                              §§goto(addr276);
                           }
                           §§goto(addr387);
                        }
                     }
                     addr452:
                     §§push(this.buildNowButton);
                     if(!_loc4_)
                     {
                        §§push(Boolean(§§pop().enabled));
                        if(!_loc4_)
                        {
                           §§push(§§pop());
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              if(§§pop())
                              {
                                 if(!_loc4_)
                                 {
                                    §§pop();
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§goto(addr443);
                                    }
                                    §§goto(addr387);
                                 }
                              }
                              §§goto(addr494);
                           }
                           §§goto(addr542);
                        }
                        §§goto(addr387);
                     }
                     §§goto(addr259);
                  }
                  if(§§pop() == §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(this.buildNowButton);
                        if(_loc5_)
                        {
                           addr319:
                           §§push("dd_button_icon");
                           if(_loc5_ || Boolean(_loc1_))
                           {
                              §§goto(addr327);
                           }
                           else
                           {
                              §§goto(addr397);
                           }
                        }
                        §§goto(addr452);
                     }
                     else
                     {
                        §§goto(addr387);
                     }
                  }
                  else
                  {
                     §§push(this._data);
                  }
                  §§goto(addr443);
               }
               addr377:
               §§goto(addr379);
               §§push(BlueprintVo.STATE_PERMISSION_AVAILABLE);
            }
            §§goto(addr377);
            §§push(§§pop().state);
         }
         §§push(this.buildNowButton);
         if(_loc5_)
         {
            §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
            if(_loc5_ || _loc2_)
            {
               §§goto(addr227);
            }
            §§goto(addr440);
         }
         §§goto(addr319);
      }
      
      private function _ArchitectTemplate_Powerplant_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 25;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr94);
               }
               addr81:
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr94);
            }
            addr91:
            _loc1_.document = this;
            §§goto(addr94);
         }
         _loc1_.top = -9;
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Powerplant_LocaLabel1_i()];
            if(!_loc2_)
            {
               §§goto(addr81);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr91);
      }
      
      private function _ArchitectTemplate_Powerplant_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.maxWidth = 690;
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_)
               {
               }
               addr52:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr64:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr79:
                     BindingManager.executeBindings(this,"flavorText",this.flavorText);
                  }
                  §§goto(addr85);
               }
            }
            _loc1_.styleName = "flavorText";
            if(!_loc2_)
            {
               _loc1_.id = "flavorText";
               if(!_loc2_)
               {
                  §§goto(addr52);
               }
               §§goto(addr79);
            }
            §§goto(addr64);
         }
         this.flavorText = _loc1_;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr64);
         }
         addr85:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 240;
            if(!_loc2_)
            {
               _loc1_.height = 300;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.left = 4;
                  if(!_loc2_)
                  {
                     _loc1_.bottom = 10;
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.mxmlContent = [this._ArchitectTemplate_Powerplant_StickyNoteComponent1_i(),this._ArchitectTemplate_Powerplant_BuildingCostComponent1_i(),this._ArchitectTemplate_Powerplant_BuildingConstructionStepsComponent1_i()];
               if(_loc3_)
               {
               }
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
            }
         }
         addr88:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_)
         {
            _loc1_.width = 226;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = 88;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.height = 120;
                  if(!_loc3_)
                  {
                     _loc1_.left = 8;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.visible = false;
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Powerplant_Array4_c);
                           if(_loc2_ || _loc3_)
                           {
                              _loc1_.id = "restrictionGroup";
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        §§goto(addr122);
                     }
                     addr116:
                     BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
                     §§goto(addr122);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr122);
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr116);
         }
         this.restrictionGroup = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr116);
         }
         addr122:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_Array4_c() : Array
      {
         return [this._ArchitectTemplate_Powerplant_DynamicImageButton1_i(),this._ArchitectTemplate_Powerplant_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_Powerplant_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!_loc3_)
            {
               _loc1_.right = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc3_)
                  {
                  }
                  addr58:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        addr75:
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     addr90:
                     BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
                  }
                  this.restrictionFeatureButton = _loc1_;
                  if(!_loc3_)
                  {
                     §§goto(addr90);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
         if(_loc2_)
         {
            _loc1_.id = "restrictionFeatureButton";
            if(_loc2_)
            {
               §§goto(addr58);
            }
            §§goto(addr75);
         }
         §§goto(addr90);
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
      
      private function _ArchitectTemplate_Powerplant_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.top = 9;
               if(_loc2_)
               {
               }
               addr58:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr71);
            }
            _loc1_.document = this;
            addr71:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Powerplant_PostitHeaderComponent1_i(),this._ArchitectTemplate_Powerplant_HGroup2_c()];
         if(_loc3_)
         {
         }
         §§goto(addr58);
      }
      
      private function _ArchitectTemplate_Powerplant_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!_loc2_)
         {
            _loc1_.id = "restrictionHeader";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr70);
               }
            }
            this.restrictionHeader = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr70);
         }
         BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
         addr70:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_)
            {
            }
            addr62:
            _loc1_.document = this;
            §§goto(addr65);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Powerplant_BriskImageDynaLib1_i(),this._ArchitectTemplate_Powerplant_LocaLabel2_i()];
            if(_loc3_)
            {
            }
            addr65:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr62);
            }
         }
         §§goto(addr62);
      }
      
      private function _ArchitectTemplate_Powerplant_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(_loc2_)
               {
                  _loc1_.id = "restrictionGfx";
                  if(_loc2_)
                  {
                  }
               }
               addr58:
               this.restrictionGfx = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
               }
            }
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
            §§goto(addr58);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr75);
         }
         _loc1_.id = "restrictionName";
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               addr69:
               BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
            }
            this.restrictionName = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr69);
            }
         }
         addr75:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.height = 115;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr66:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               _loc1_.id = "costComponent";
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr66);
               }
               §§goto(addr104);
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            addr93:
            this.costComponent = _loc1_;
            if(_loc2_)
            {
               addr98:
               BindingManager.executeBindings(this,"costComponent",this.costComponent);
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _ArchitectTemplate_Powerplant_BuildingConstructionStepsComponent1_i() : BuildingConstructionStepsComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BuildingConstructionStepsComponent = new BuildingConstructionStepsComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 130;
               if(_loc3_)
               {
               }
               addr47:
               _loc1_.id = "constructionStepsComponent";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr69);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr69);
               }
               addr69:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr74:
                  this.constructionStepsComponent = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr90);
               }
               BindingManager.executeBindings(this,"constructionStepsComponent",this.constructionStepsComponent);
               addr90:
               return _loc1_;
            }
            §§goto(addr74);
         }
         _loc1_.bottom = -10;
         if(_loc2_)
         {
         }
         §§goto(addr47);
      }
      
      private function _ArchitectTemplate_Powerplant_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.left = 240;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.right = 220;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.height = 300;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.bottom = 15;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr123:
               _loc1_.document = this;
            }
            §§goto(addr126);
         }
         _loc1_.verticalAlign = "top";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc2_)
            {
               _loc1_.gap = 15;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Powerplant_DetailsCenterComponent1_i(),this._ArchitectTemplate_Powerplant_MultistateButton1_i()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr123);
               }
            }
         }
         addr126:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "center";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr78);
         }
         this.center = _loc1_;
         if(_loc2_ || _loc3_)
         {
            addr78:
            BindingManager.executeBindings(this,"center",this.center);
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.width = 204;
            if(!_loc3_)
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(!_loc3_)
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            _loc1_.id = "buildNowButton";
            if(_loc3_)
            {
            }
            addr73:
            this.buildNowButton = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr78);
            }
            addr78:
            BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ArchitectTemplate_Powerplant_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 220;
            if(_loc3_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.height = 300;
         if(!_loc2_)
         {
            _loc1_.right = -4;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.bottom = 10;
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr69);
               }
            }
            addr69:
            _loc1_.mxmlContent = [this._ArchitectTemplate_Powerplant_StickyNoteComponent2_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     addr86:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _ArchitectTemplate_Powerplant_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 150;
               if(_loc3_)
               {
                  _loc1_.bottom = 120;
                  if(!_loc2_)
                  {
                     _loc1_.tapeTop = true;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.right = 15;
                        if(_loc2_)
                        {
                        }
                     }
                     addr82:
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr90);
            }
            _loc1_.document = this;
            §§goto(addr90);
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Powerplant_Array9_c);
         if(!_loc2_)
         {
            §§goto(addr82);
         }
         addr90:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_Array9_c() : Array
      {
         return [this._ArchitectTemplate_Powerplant_VGroup3_i(),this._ArchitectTemplate_Powerplant_DynamicImageButton2_i()];
      }
      
      private function _ArchitectTemplate_Powerplant_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.paddingTop = 5;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Powerplant_PostitHeaderComponent2_i(),this._ArchitectTemplate_Powerplant_HGroup3_c()];
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr77:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     addr92:
                     BindingManager.executeBindings(this,"effectsGroup",this.effectsGroup);
                  }
                  this.effectsGroup = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr92);
                  }
               }
               _loc1_.id = "effectsGroup";
               if(!_loc3_)
               {
                  §§goto(addr77);
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr77);
         }
         addr98:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "effectsHeader";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr78:
               BindingManager.executeBindings(this,"effectsHeader",this.effectsHeader);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr78);
               }
            }
            this.effectsHeader = _loc1_;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.paddingTop = 10;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.mxmlContent = [this._ArchitectTemplate_Powerplant_List1_i()];
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr88);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         addr88:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_)
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Powerplant_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.setStyle("skinClass",ArchitectImageValueSkin);
               if(_loc3_ || _loc3_)
               {
                  _loc1_.id = "effectsList";
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr97);
         }
         this.effectsList = _loc1_;
         if(_loc3_ || _loc2_)
         {
            BindingManager.executeBindings(this,"effectsList",this.effectsList);
         }
         addr97:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || _loc2_)
         {
            _loc1_.generator = ArchitectImageValueItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Powerplant_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_)
            {
               _loc1_.right = 0;
               if(!_loc2_)
               {
                  _loc1_.top = -10;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               addr64:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr76:
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               this.effectFeatureButton = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
               }
            }
            _loc1_.addEventListener("click",this.__effectFeatureButton_click);
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "effectFeatureButton";
               if(!_loc2_)
               {
                  §§goto(addr64);
               }
            }
            §§goto(addr76);
         }
         return _loc1_;
      }
      
      public function __effectFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleEffectFeatureClick();
         }
      }
      
      public function ___ArchitectTemplate_Powerplant_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._597326554buildNowButton = param1;
                  if(!(_loc3_ && _loc3_))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
         addr73:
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1364013995center = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
                  }
               }
            }
         }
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1976000313constructionStepsComponent = param1;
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"constructionStepsComponent",_loc2_,param1));
         addr62:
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1253508016costComponent = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
         addr73:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1768900535effectFeatureButton = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsGroup() : VGroup
      {
         return this._490397341effectsGroup;
      }
      
      public function set effectsGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._490397341effectsGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._490397341effectsGroup = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsGroup",_loc2_,param1));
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
      public function get effectsHeader() : PostitHeaderComponent
      {
         return this._1961361873effectsHeader;
      }
      
      public function set effectsHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1961361873effectsHeader;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1961361873effectsHeader = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsHeader",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1678527680effectsList = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsList",_loc2_,param1));
            }
         }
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
               if(!(_loc3_ && _loc3_))
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
               }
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
      public function get restrictionFeatureButton() : DynamicImageButton
      {
         return this._188635812restrictionFeatureButton;
      }
      
      public function set restrictionFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._188635812restrictionFeatureButton;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._188635812restrictionFeatureButton = param1;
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
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._294445069restrictionGfx = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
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
               if(_loc4_ || _loc3_)
               {
                  this._505777645restrictionGroup = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr65);
            }
         }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1516951929restrictionHeader = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
               }
            }
         }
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._538066039restrictionName = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr69);
            }
         }
         addr77:
      }
   }
}

