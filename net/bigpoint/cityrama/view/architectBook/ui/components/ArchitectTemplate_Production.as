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
   import net.bigpoint.cityrama.view.architectBook.ui.skins.ArchitectNeedsSkin;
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
   
   public class ArchitectTemplate_Production extends Group
   {
      public static const NAME:String = "ArchitectTemplate_Production";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "ArchitectTemplate_Production";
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
      
      private var _1491869139productList:List;
      
      private var _657193711productsHeader:PostitHeaderComponent;
      
      private var _188635812restrictionFeatureButton:DynamicImageButton;
      
      private var _294445069restrictionGfx:BriskImageDynaLib;
      
      private var _505777645restrictionGroup:StickyNoteComponent;
      
      private var _1516951929restrictionHeader:PostitHeaderComponent;
      
      private var _538066039restrictionName:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintVo;
      
      private var _veryData:VerifiedBlueprintVo;
      
      public function ArchitectTemplate_Production()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc1_)
                  {
                  }
                  addr68:
                  this.mxmlContent = [this._ArchitectTemplate_Production_HGroup1_c(),this._ArchitectTemplate_Production_Group2_c(),this._ArchitectTemplate_Production_VGroup2_c(),this._ArchitectTemplate_Production_Group3_c()];
                  if(_loc1_ && _loc1_)
                  {
                  }
               }
               this.percentHeight = 100;
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr68);
               }
            }
            this.addEventListener("creationComplete",this.___ArchitectTemplate_Production_Group1_creationComplete);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     return;
                  }
               }
            }
            §§goto(addr61);
         }
         this.__moduleFactoryInitialized = true;
         addr61:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            this.effectsHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            if(_loc3_)
            {
            }
            this.restrictionFeatureButton.enabled = this.restrictionFeatureButton.visible = false;
            §§goto(addr90);
         }
         this.productsHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.products");
         if(_loc4_ || Boolean(this))
         {
            this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
            if(_loc4_)
            {
               §§push(this.buildNowButton);
               if(!(_loc3_ && _loc3_))
               {
                  §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
                  if(_loc4_)
                  {
                     §§push(this.buildNowButton);
                  }
               }
               §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
               if(!(_loc3_ && _loc2_))
               {
                  addr90:
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.setupCenter();
                     if(_loc4_)
                     {
                     }
                     §§goto(addr121);
                  }
                  this.updateAll();
                  §§goto(addr121);
               }
            }
            addr121:
            return;
         }
         §§goto(addr90);
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      private function handleBuildClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            dispatchEvent(new Event("buildNow"));
         }
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event("effectFeatureClick"));
         }
      }
      
      private function handleRestrictionFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new Event("restrictionFeatureClick"));
         }
      }
      
      public function setData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._data = param1.bluePrintVO;
            if(!(_loc2_ && _loc2_))
            {
               this._veryData = param1;
               if(_loc3_ || _loc2_)
               {
               }
            }
            invalidateProperties();
         }
      }
      
      private function updateAll() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.flavorText);
            §§push(LocaUtils);
            §§push("rcl.playfielditems.shortdescription");
            §§push("rcl.playfielditems.shortdescription.");
            if(_loc1_)
            {
               §§push(§§pop() + this._data.configObj.localeId);
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(_loc1_ || _loc2_)
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(_loc1_)
               {
                  if(§§pop() != "")
                  {
                     if(_loc1_ || _loc1_)
                     {
                        §§push(this.restrictionGfx);
                        if(_loc1_)
                        {
                           §§push(this._veryData);
                           if(!_loc2_)
                           {
                              §§push(§§pop().buildableLandVO);
                              if(_loc1_ || _loc2_)
                              {
                                 §§push(§§pop().visualLibName);
                                 if(!_loc2_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§push(this.restrictionGfx);
                                       if(_loc1_ || _loc2_)
                                       {
                                          §§push(this._veryData);
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§push(§§pop().buildableLandVO);
                                             if(_loc1_ || _loc1_)
                                             {
                                             }
                                             addr116:
                                             §§pop().toolTip = §§pop().toolTip;
                                             addr115:
                                             if(_loc1_ || _loc2_)
                                             {
                                             }
                                             addr165:
                                             §§push(this._data);
                                             if(_loc1_ || _loc2_)
                                             {
                                                §§push(§§pop().state);
                                                if(_loc1_)
                                                {
                                                }
                                                addr218:
                                                addr220:
                                                §§push(§§pop() == BlueprintVo.STATE_BUY_MORE_WITH_RC);
                                                if(_loc1_ || Boolean(this))
                                                {
                                                   addr228:
                                                   if(§§pop())
                                                   {
                                                      if(_loc1_)
                                                      {
                                                         §§push(this.costComponent);
                                                         if(!_loc2_)
                                                         {
                                                            §§push("noCosts");
                                                            if(!(_loc2_ && Boolean(this)))
                                                            {
                                                               §§pop().currentState = §§pop();
                                                               if(!_loc2_)
                                                               {
                                                                  §§push(this.costComponent);
                                                                  if(_loc1_)
                                                                  {
                                                                     §§pop().invalidateProperties();
                                                                     if(_loc1_ || _loc2_)
                                                                     {
                                                                     }
                                                                  }
                                                                  §§goto(addr368);
                                                               }
                                                               addr291:
                                                               §§push(this.constructionStepsComponent);
                                                               if(!(_loc2_ && Boolean(this)))
                                                               {
                                                                  §§push("noSteps");
                                                                  if(!(_loc2_ && _loc2_))
                                                                  {
                                                                     §§pop().currentState = §§pop();
                                                                     if(!_loc1_)
                                                                     {
                                                                        addr327:
                                                                        this.constructionStepsComponent.setData(this._veryData.materialVOList);
                                                                        addr325:
                                                                        if(_loc1_ || _loc2_)
                                                                        {
                                                                           addr345:
                                                                           this.effectsList.dataProvider = this._veryData.consequenceVOList;
                                                                           if(_loc2_)
                                                                           {
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr368);
                                                                  }
                                                                  §§goto(addr366);
                                                               }
                                                               else
                                                               {
                                                                  addr321:
                                                                  §§push("hasSteps");
                                                               }
                                                               §§pop().currentState = §§pop();
                                                               if(_loc1_)
                                                               {
                                                                  §§goto(addr325);
                                                               }
                                                               addr366:
                                                               this.setTooltips();
                                                               §§goto(addr368);
                                                            }
                                                            addr285:
                                                            §§push(this._data.hasConstructionSteps);
                                                         }
                                                         else
                                                         {
                                                            addr268:
                                                            §§push("hasCosts");
                                                         }
                                                         §§pop().currentState = §§pop();
                                                         if(_loc2_)
                                                         {
                                                         }
                                                         §§goto(addr285);
                                                      }
                                                      §§goto(addr345);
                                                   }
                                                   else
                                                   {
                                                      §§push(this.costComponent);
                                                      if(_loc1_ || Boolean(this))
                                                      {
                                                         §§goto(addr268);
                                                      }
                                                   }
                                                   addr274:
                                                   §§pop().setData(this._veryData.costVOList);
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      §§goto(addr285);
                                                   }
                                                   §§goto(addr368);
                                                }
                                                if(!§§pop())
                                                {
                                                   if(_loc1_)
                                                   {
                                                      §§goto(addr291);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(this.constructionStepsComponent);
                                                   if(!(_loc2_ && _loc2_))
                                                   {
                                                      §§goto(addr321);
                                                   }
                                                }
                                                §§goto(addr327);
                                             }
                                             §§goto(addr218);
                                             §§push(§§pop().state);
                                             addr158:
                                          }
                                       }
                                    }
                                    this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                                    if(_loc1_ || _loc2_)
                                    {
                                       §§push(this.restrictionGroup);
                                       if(!(_loc2_ && _loc1_))
                                       {
                                          §§push(true);
                                          if(_loc1_ || _loc2_)
                                          {
                                             §§pop().visible = §§pop();
                                             if(_loc1_)
                                             {
                                                §§goto(addr158);
                                             }
                                          }
                                          §§goto(addr368);
                                       }
                                       §§goto(addr162);
                                    }
                                    §§goto(addr366);
                                 }
                                 addr107:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!_loc2_)
                                 {
                                    §§push(this.restrictionGfx);
                                 }
                              }
                              §§push(§§pop().visualName);
                              if(!_loc2_)
                              {
                                 §§goto(addr107);
                              }
                              §§goto(addr116);
                           }
                           addr114:
                           §§goto(addr115);
                           §§push(§§pop().buildableLandVO);
                        }
                        §§goto(addr114);
                        §§push(this._veryData);
                     }
                     §§goto(addr274);
                     §§push(this.costComponent);
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  addr162:
                  §§pop().visible = §§pop();
                  if(!_loc2_)
                  {
                     §§goto(addr165);
                  }
                  addr368:
                  return;
                  §§push(false);
               }
               §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
               if(_loc1_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc1_ || Boolean(this))
                  {
                     if(!§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(_loc1_ || _loc1_)
                           {
                           }
                           §§goto(addr285);
                        }
                        §§goto(addr218);
                     }
                  }
                  §§goto(addr228);
               }
               §§goto(addr220);
            }
            this.productList.dataProvider = this._veryData.outcomeVOList;
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr366);
            }
            §§goto(addr368);
         }
         §§push(this._data);
         if(_loc1_ || _loc2_)
         {
            §§goto(addr116);
         }
         §§goto(addr285);
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._veryData = param1;
            if(_loc3_ || _loc3_)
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
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowLeft"));
         if(_loc6_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight"));
         if(_loc6_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!_loc5_)
         {
            §§push(this.center);
            if(!_loc5_)
            {
               §§push("tooltipLeftScroll");
               if(!_loc5_)
               {
                  addr54:
                  §§push(_loc1_);
                  if(!_loc5_)
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     if(_loc6_)
                     {
                        §§push(this.center);
                     }
                  }
                  §§pop().setStyle(§§pop(),§§pop());
               }
               addr53:
               §§goto(addr54);
               §§push(_loc2_);
            }
            §§goto(addr53);
            §§push("tooltipRightScroll");
         }
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.products.arrowLeft"));
         if(_loc6_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.products.arrowRight"));
         if(!_loc5_)
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         if(_loc6_)
         {
            this.productList.setStyle("tooltipLeft",_loc3_);
            if(_loc6_)
            {
               this.productList.setStyle("tooltipRight",_loc4_);
               if(!(_loc5_ && _loc2_))
               {
                  this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
                  if(!_loc5_)
                  {
                     §§push(this._data);
                     if(_loc6_)
                     {
                        addr141:
                        §§push(§§pop().permissionBuyable);
                        if(!_loc5_)
                        {
                           §§push(§§pop());
                           if(!_loc5_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    §§pop();
                                    if(_loc6_ || _loc1_)
                                    {
                                    }
                                 }
                                 addr140:
                                 §§push(!§§pop());
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc5_ && Boolean(this))
                           {
                           }
                        }
                        this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
                        if(_loc5_ && _loc1_)
                        {
                        }
                     }
                     addr132:
                     §§push(§§pop().locked);
                     if(!(_loc5_ && _loc3_))
                     {
                        §§goto(addr140);
                     }
                     §§goto(addr141);
                  }
                  §§goto(addr177);
               }
               §§goto(addr132);
               §§push(this._data);
            }
         }
         this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
         addr177:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.commitProperties();
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr137);
         }
         §§push(this.buildNowButton);
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._data);
            if(_loc1_ || Boolean(this))
            {
               §§push(§§pop().buildPermissionAmount > 0);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_ || _loc2_)
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this._data);
                              if(_loc2_)
                              {
                              }
                              §§goto(addr104);
                           }
                        }
                        addr80:
                        §§push(!§§pop());
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr97:
                        §§pop();
                     }
                  }
                  §§goto(addr89);
               }
               addr89:
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     §§goto(addr97);
                  }
               }
               addr104:
               addr100:
               §§push(§§pop().userCanAfford);
               if(_loc1_)
               {
                  §§push(§§pop());
               }
               §§pop().enabled = §§pop();
               if(_loc1_ || Boolean(this))
               {
                  this.setupCenter();
                  if(_loc1_ || _loc1_)
                  {
                  }
                  §§goto(addr137);
               }
               this.setTooltips();
               if(_loc1_ || Boolean(this))
               {
                  §§goto(addr137);
               }
               addr137:
               this.updateAll();
               return;
               §§push(§§pop());
            }
            §§push(§§pop().locked);
            if(_loc1_)
            {
               §§goto(addr80);
            }
            §§goto(addr104);
         }
         §§goto(addr100);
         §§push(this._data);
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            §§push(this._data);
            if(!_loc4_)
            {
               §§push(§§pop().state);
               if(!_loc4_)
               {
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(_loc5_ || Boolean(this))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc5_)
                        {
                           §§push(this.buildNowButton);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(true);
                              if(_loc5_)
                              {
                                 §§pop().enabled = §§pop();
                                 if(_loc5_ || Boolean(this))
                                 {
                                    §§push(this.buildNowButton);
                                    if(_loc5_ || _loc2_)
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(!_loc4_)
                                       {
                                          §§pop().label = §§pop();
                                          addr340:
                                          if(!_loc4_)
                                          {
                                             §§push(this.buildNowButton);
                                             if(_loc5_)
                                             {
                                             }
                                             addr414:
                                             §§push(false);
                                             if(!(_loc4_ && _loc2_))
                                             {
                                                addr422:
                                                §§pop().showSparkle = §§pop();
                                                if(!_loc4_)
                                                {
                                                   addr425:
                                                   §§push(this.buildNowButton);
                                                   if(!(_loc4_ && Boolean(this)))
                                                   {
                                                      addr564:
                                                      §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                                      if(_loc5_)
                                                      {
                                                         §§pop().toolTip = §§pop();
                                                         if(_loc5_ || Boolean(this))
                                                         {
                                                         }
                                                         addr561:
                                                         §§push(this.buildNowButton);
                                                         if(_loc5_)
                                                         {
                                                            addr501:
                                                            §§push(this._data);
                                                            if(_loc5_)
                                                            {
                                                               §§push(§§pop().userCanAfford);
                                                               if(!(_loc4_ && _loc1_))
                                                               {
                                                                  §§push(!§§pop());
                                                                  if(_loc5_)
                                                                  {
                                                                     addr516:
                                                                     §§push(§§pop());
                                                                     if(_loc5_ || _loc3_)
                                                                     {
                                                                        addr524:
                                                                        if(§§pop())
                                                                        {
                                                                           if(_loc5_ || _loc3_)
                                                                           {
                                                                              §§pop();
                                                                              if(_loc4_ && Boolean(this))
                                                                              {
                                                                              }
                                                                           }
                                                                           addr575:
                                                                           §§pop().showPlus = §§pop();
                                                                           addr576:
                                                                           var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                                                           var _loc2_:* = false;
                                                                           if(_loc5_)
                                                                           {
                                                                              §§push(this._data);
                                                                              if(_loc5_ || _loc3_)
                                                                              {
                                                                                 §§push(§§pop().permissionBuyable);
                                                                                 if(_loc5_)
                                                                                 {
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc4_ && Boolean(_loc1_))
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr638);
                                                                                    }
                                                                                    §§goto(addr632);
                                                                                 }
                                                                                 §§goto(addr624);
                                                                              }
                                                                              addr606:
                                                                              if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                                                              {
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    addr624:
                                                                                    _loc2_ = §§pop();
                                                                                    if(_loc5_ || Boolean(this))
                                                                                    {
                                                                                       addr632:
                                                                                       _loc1_.blueprintVO = this._data;
                                                                                       if(_loc4_)
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr638);
                                                                                    }
                                                                                    addr638:
                                                                                    this.center.data = _loc1_;
                                                                                    return;
                                                                                    §§push(true);
                                                                                 }
                                                                                 §§goto(addr638);
                                                                              }
                                                                              §§goto(addr632);
                                                                           }
                                                                           §§goto(addr606);
                                                                           §§push(this._data);
                                                                        }
                                                                     }
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc5_ || Boolean(this))
                                                                        {
                                                                        }
                                                                     }
                                                                     §§goto(addr575);
                                                                  }
                                                               }
                                                               addr560:
                                                               §§pop();
                                                            }
                                                            addr563:
                                                            §§push(§§pop().state);
                                                         }
                                                         §§goto(addr563);
                                                         §§push(this._data);
                                                      }
                                                      §§push(§§pop() == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                      if(!(_loc4_ && Boolean(_loc1_)))
                                                      {
                                                         addr574:
                                                         §§push(!§§pop());
                                                      }
                                                      §§goto(addr575);
                                                   }
                                                   addr540:
                                                   §§push(Boolean(this.buildNowButton.enabled));
                                                   if(_loc4_ && Boolean(_loc1_))
                                                   {
                                                   }
                                                   §§goto(addr574);
                                                }
                                                addr448:
                                                §§push(this.buildNowButton);
                                                if(_loc5_)
                                                {
                                                   addr452:
                                                   §§push(this.buildNowButton);
                                                   if(!_loc4_)
                                                   {
                                                      addr456:
                                                      §§push(Boolean(§§pop().enabled));
                                                      if(_loc5_ || Boolean(this))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc5_ || _loc3_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc4_)
                                                               {
                                                               }
                                                               §§goto(addr575);
                                                            }
                                                         }
                                                         §§goto(addr524);
                                                      }
                                                      §§pop();
                                                      if(_loc5_)
                                                      {
                                                         §§push(this._data);
                                                         if(_loc5_)
                                                         {
                                                            §§push(§§pop().locked);
                                                            if(_loc5_)
                                                            {
                                                               §§push(!§§pop());
                                                               if(_loc4_)
                                                               {
                                                               }
                                                               §§goto(addr560);
                                                            }
                                                            §§goto(addr516);
                                                         }
                                                         §§goto(addr563);
                                                      }
                                                   }
                                                   §§goto(addr540);
                                                }
                                                §§goto(addr561);
                                             }
                                             §§goto(addr516);
                                             §§push(§§pop());
                                          }
                                          §§push(this.buildNowButton);
                                          if(_loc5_ || _loc3_)
                                          {
                                          }
                                          §§goto(addr452);
                                       }
                                       addr291:
                                       §§pop().imageNameLeft = §§pop();
                                       if(_loc5_)
                                       {
                                          addr294:
                                          §§push(this._data);
                                          if(_loc4_)
                                          {
                                          }
                                          §§push(§§pop().state);
                                       }
                                       §§goto(addr340);
                                    }
                                 }
                              }
                              §§pop().enabled = §§pop();
                              if(_loc5_ || _loc3_)
                              {
                                 §§goto(addr561);
                              }
                              §§goto(addr576);
                           }
                           §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                           if(_loc5_ || _loc2_)
                           {
                              §§pop().toolTip = §§pop();
                              if(_loc5_ || Boolean(_loc1_))
                              {
                                 §§push(this.buildNowButton);
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§push("button_icon_build");
                                    if(_loc5_ || _loc3_)
                                    {
                                       §§pop().imageNameLeft = §§pop();
                                       if(_loc5_ || Boolean(_loc1_))
                                       {
                                          §§push(this.buildNowButton);
                                          if(_loc5_ || Boolean(_loc1_))
                                          {
                                             §§push("gui_popups_paperPopup");
                                             if(!(_loc4_ && Boolean(this)))
                                             {
                                                §§pop().libNameLeft = §§pop();
                                                if(_loc5_)
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(!_loc4_)
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(!(_loc4_ && _loc3_))
                                                      {
                                                         §§push("");
                                                         if(_loc5_ || Boolean(_loc1_))
                                                         {
                                                            addr286:
                                                            §§push(§§pop());
                                                            if(!(_loc4_ && _loc3_))
                                                            {
                                                               var _loc3_:* = §§pop();
                                                               if(_loc5_)
                                                               {
                                                                  §§pop().libNameRight = §§pop();
                                                                  if(!_loc4_)
                                                                  {
                                                                     §§push(_loc3_);
                                                                     if(_loc5_ || _loc2_)
                                                                     {
                                                                        if(_loc4_ && Boolean(_loc1_))
                                                                        {
                                                                        }
                                                                     }
                                                                     addr375:
                                                                     §§pop().toolTip = §§pop();
                                                                     if(_loc5_ || _loc2_)
                                                                     {
                                                                        addr383:
                                                                        §§goto(addr448);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr392:
                                                                        §§push(this.buildNowButton);
                                                                        if(!_loc4_)
                                                                        {
                                                                           addr397:
                                                                           §§pop().imageNameRight = "layer_cc_icon";
                                                                           if(_loc4_ && _loc2_)
                                                                           {
                                                                           }
                                                                           §§goto(addr561);
                                                                        }
                                                                     }
                                                                     §§goto(addr561);
                                                                  }
                                                                  addr288:
                                                                  if(!_loc4_)
                                                                  {
                                                                     §§goto(addr291);
                                                                  }
                                                                  §§goto(addr375);
                                                               }
                                                               addr287:
                                                               §§goto(addr288);
                                                               §§push(_loc3_);
                                                            }
                                                            §§pop().libNameLeft = §§pop();
                                                            §§goto(addr287);
                                                         }
                                                         else
                                                         {
                                                            addr284:
                                                            §§push(§§pop());
                                                         }
                                                         _loc3_ = §§pop();
                                                         §§goto(addr286);
                                                      }
                                                      §§goto(addr540);
                                                   }
                                                   §§goto(addr501);
                                                }
                                                §§goto(addr294);
                                             }
                                             addr332:
                                             §§pop().imageNameRight = §§pop();
                                             if(!(_loc4_ && Boolean(_loc1_)))
                                             {
                                                §§goto(addr340);
                                             }
                                             §§goto(addr575);
                                          }
                                       }
                                       else
                                       {
                                          addr240:
                                          §§push(this.buildNowButton);
                                          if(_loc5_ || Boolean(this))
                                          {
                                             §§push("gui_resources_icons");
                                             if(_loc4_ && _loc2_)
                                             {
                                             }
                                             §§goto(addr397);
                                          }
                                       }
                                       addr329:
                                       §§push("dd_button_icon");
                                       if(_loc5_)
                                       {
                                          §§goto(addr332);
                                       }
                                       §§goto(addr397);
                                    }
                                    §§pop().libNameRight = §§pop();
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§push(this.buildNowButton);
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          §§push(this.buildNowButton);
                                          if(_loc5_ || Boolean(this))
                                          {
                                             §§goto(addr284);
                                             §§push("");
                                          }
                                          §§goto(addr456);
                                       }
                                       §§goto(addr540);
                                    }
                                    §§goto(addr392);
                                 }
                                 §§goto(addr452);
                              }
                           }
                           §§pop().imageNameRight = §§pop();
                           if(!_loc5_)
                           {
                              §§goto(addr340);
                           }
                           §§goto(addr452);
                        }
                        §§goto(addr448);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(_loc5_)
                        {
                           §§push(true);
                           if(!_loc4_)
                           {
                              §§pop().enabled = §§pop();
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§push(this.buildNowButton);
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                                    if(_loc5_ || _loc2_)
                                    {
                                       §§pop().label = §§pop();
                                       if(!(_loc4_ && Boolean(_loc1_)))
                                       {
                                          §§goto(addr240);
                                       }
                                       §§goto(addr448);
                                    }
                                    §§goto(addr375);
                                 }
                                 §§goto(addr561);
                              }
                              §§goto(addr383);
                           }
                           §§goto(addr422);
                        }
                     }
                     §§push(true);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§pop().showSparkle = §§pop();
                        if(!_loc4_)
                        {
                           §§push(this.buildNowButton);
                           if(_loc5_)
                           {
                              §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr375);
                              }
                              §§goto(addr564);
                           }
                           §§goto(addr414);
                        }
                        §§goto(addr561);
                     }
                     §§goto(addr456);
                  }
                  addr389:
                  if(§§pop() == §§pop())
                  {
                     if(_loc5_)
                     {
                        §§goto(addr392);
                     }
                  }
                  §§goto(addr422);
               }
               addr387:
               §§goto(addr389);
               §§push(BlueprintVo.STATE_PERMISSION_AVAILABLE);
            }
            §§push(§§pop().state);
            if(_loc5_ || _loc2_)
            {
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(!_loc4_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc5_ || _loc2_)
                     {
                        §§push(this.buildNowButton);
                        if(!_loc4_)
                        {
                           §§goto(addr329);
                        }
                        §§goto(addr452);
                     }
                     §§goto(addr425);
                  }
                  else
                  {
                     §§goto(addr294);
                     §§push(this._data);
                  }
                  §§goto(addr422);
               }
               §§goto(addr389);
            }
            §§goto(addr387);
         }
         §§push(this.buildNowButton);
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr414);
         }
         §§goto(addr564);
      }
      
      private function _ArchitectTemplate_Production_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.height = 25;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                        _loc1_.top = -9;
                        if(!(_loc3_ && _loc3_))
                        {
                           _loc1_.mxmlContent = [this._ArchitectTemplate_Production_LocaLabel1_i()];
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                           §§goto(addr93);
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr93);
            }
         }
         _loc1_.document = this;
         addr93:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxWidth = 690;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "flavorText";
                     if(_loc3_ || _loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr94);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr94);
         }
         this.flavorText = _loc1_;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr94);
         }
         addr94:
         BindingManager.executeBindings(this,"flavorText",this.flavorText);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 240;
            if(_loc3_)
            {
               _loc1_.height = 300;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.left = 4;
                  if(!_loc2_)
                  {
                     _loc1_.bottom = 10;
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.mxmlContent = [this._ArchitectTemplate_Production_StickyNoteComponent1_i(),this._ArchitectTemplate_Production_BuildingCostComponent1_i(),this._ArchitectTemplate_Production_BuildingConstructionStepsComponent1_i()];
                        if(_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 226;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = 88;
               if(_loc2_)
               {
                  _loc1_.height = 120;
                  if(_loc2_)
                  {
                     _loc1_.left = 8;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr86);
                  }
                  _loc1_.visible = false;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Production_Array4_c);
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr91);
               }
            }
         }
         _loc1_.id = "restrictionGroup";
         if(!_loc3_)
         {
            §§goto(addr86);
         }
         addr86:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr91:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr101);
            }
         }
         this.restrictionGroup = _loc1_;
         if(_loc2_)
         {
            §§goto(addr101);
         }
         addr101:
         BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_Array4_c() : Array
      {
         return [this._ArchitectTemplate_Production_DynamicImageButton1_i(),this._ArchitectTemplate_Production_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_Production_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "featureInfoButton";
            if(!_loc2_)
            {
               _loc1_.right = 0;
               if(!_loc2_)
               {
                  _loc1_.top = 0;
                  if(!_loc2_)
                  {
                     _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.id = "restrictionFeatureButton";
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     addr96:
                     BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
                  }
               }
               addr81:
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
                  addr91:
                  this.restrictionFeatureButton = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr96);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr81);
               }
               §§goto(addr96);
            }
            §§goto(addr91);
         }
         return _loc1_;
      }
      
      public function __restrictionFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.handleRestrictionFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_Production_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.top = 9;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Production_PostitHeaderComponent1_i(),this._ArchitectTemplate_Production_HGroup2_c()];
                  if(_loc2_ && _loc2_)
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
      
      private function _ArchitectTemplate_Production_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "restrictionHeader";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               this.restrictionHeader = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr74);
         }
         BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
         addr74:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalAlign = "left";
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Production_BriskImageDynaLib1_i(),this._ArchitectTemplate_Production_LocaLabel2_i()];
                  if(_loc2_)
                  {
                  }
                  addr73:
                  _loc1_.document = this;
               }
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr73);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr100);
            }
            _loc1_.id = "restrictionGfx";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr94);
            }
         }
         this.restrictionGfx = _loc1_;
         if(_loc3_)
         {
            addr94:
            BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
            §§goto(addr100);
         }
         addr100:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc2_)
            {
               _loc1_.id = "restrictionName";
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr79);
                  }
               }
            }
            this.restrictionName = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
         addr79:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.top = 0;
               if(_loc3_)
               {
                  _loc1_.height = 115;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr84);
         }
         _loc1_.id = "costComponent";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr74:
            this.costComponent = _loc1_;
            if(_loc3_ || _loc2_)
            {
               addr84:
               BindingManager.executeBindings(this,"costComponent",this.costComponent);
               §§goto(addr90);
            }
            addr90:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _ArchitectTemplate_Production_BuildingConstructionStepsComponent1_i() : BuildingConstructionStepsComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BuildingConstructionStepsComponent = new BuildingConstructionStepsComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 130;
               if(_loc3_)
               {
                  _loc1_.bottom = -10;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "constructionStepsComponent";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr80);
                  }
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr74);
                     }
                  }
               }
            }
         }
         this.constructionStepsComponent = _loc1_;
         if(!_loc2_)
         {
            addr74:
            BindingManager.executeBindings(this,"constructionStepsComponent",this.constructionStepsComponent);
            §§goto(addr80);
         }
         addr80:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.left = 240;
            if(!_loc2_)
            {
               _loc1_.right = 220;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.height = 300;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr57:
                  _loc1_.verticalAlign = "top";
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                        addr72:
                        _loc1_.gap = 15;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr111);
               }
               §§goto(addr108);
            }
            _loc1_.bottom = 15;
            if(_loc3_)
            {
               §§goto(addr57);
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Production_DetailsCenterComponent1_i(),this._ArchitectTemplate_Production_MultistateButton1_i()];
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr108:
                  _loc1_.document = this;
                  addr111:
                  return _loc1_;
               }
            }
         }
         §§goto(addr57);
      }
      
      private function _ArchitectTemplate_Production_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "center";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr74);
               }
            }
         }
         this.center = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"center",this.center);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.width = 204;
            if(_loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(!_loc3_)
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(_loc2_)
                  {
                     _loc1_.id = "buildNowButton";
                     if(_loc2_ || _loc2_)
                     {
                     }
                     addr78:
                     this.buildNowButton = _loc1_;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
               §§goto(addr61);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr61:
                  _loc1_.document = this;
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr78);
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr78);
         }
         BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
         addr94:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 220;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 290;
               if(_loc3_)
               {
               }
               addr58:
               _loc1_.mxmlContent = [this._ArchitectTemplate_Production_StickyNoteComponent2_c(),this._ArchitectTemplate_Production_StickyNoteComponent3_c()];
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr72);
               }
            }
            _loc1_.right = -4;
            if(_loc2_)
            {
               _loc1_.bottom = 30;
               if(!_loc3_)
               {
                  §§goto(addr58);
               }
               §§goto(addr72);
            }
         }
         _loc1_.document = this;
         addr72:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.height = 130;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.top = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr67:
            _loc1_.tapeRight = true;
            if(!_loc2_)
            {
               §§goto(addr79);
            }
            §§goto(addr87);
         }
         _loc1_.tapeLeft = true;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr67);
         }
         addr79:
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Production_Array9_c);
         if(!_loc2_)
         {
            addr87:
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
      
      private function _ArchitectTemplate_Production_Array9_c() : Array
      {
         return [this._ArchitectTemplate_Production_VGroup3_c()];
      }
      
      private function _ArchitectTemplate_Production_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._ArchitectTemplate_Production_PostitHeaderComponent2_i(),this._ArchitectTemplate_Production_List1_i()];
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr65);
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr62:
               _loc1_.document = this;
               §§goto(addr65);
            }
         }
         addr65:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc2_ || _loc3_)
         {
            _loc1_.id = "productsHeader";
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
               this.productsHeader = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         BindingManager.executeBindings(this,"productsHeader",this.productsHeader);
         addr64:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Production_ClassFactory1_c();
            if(_loc2_)
            {
            }
            §§goto(addr48);
         }
         _loc1_.setStyle("skinClass",ArchitectNeedsSkin);
         if(_loc2_ || Boolean(this))
         {
            addr48:
            _loc1_.id = "productList";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr75:
               this.productList = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr91);
            }
            BindingManager.executeBindings(this,"productList",this.productList);
            addr91:
            return _loc1_;
         }
         §§goto(addr75);
      }
      
      private function _ArchitectTemplate_Production_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = ArchitectNeedItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_StickyNoteComponent3_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 150;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.bottom = 0;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.tapeTop = true;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr81:
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Production_Array11_c);
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr81);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_Array11_c() : Array
      {
         return [this._ArchitectTemplate_Production_VGroup4_i(),this._ArchitectTemplate_Production_DynamicImageButton2_i()];
      }
      
      private function _ArchitectTemplate_Production_VGroup4_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.paddingTop = 5;
               if(_loc2_)
               {
               }
               §§goto(addr93);
            }
            §§goto(addr77);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Production_PostitHeaderComponent3_i(),this._ArchitectTemplate_Production_HGroup3_c()];
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "effectsGroup";
            if(_loc3_)
            {
            }
            addr77:
            this.effectsGroup = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               addr87:
               BindingManager.executeBindings(this,"effectsGroup",this.effectsGroup);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               addr93:
               return _loc1_;
            }
            §§goto(addr87);
         }
         §§goto(addr77);
      }
      
      private function _ArchitectTemplate_Production_PostitHeaderComponent3_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.id = "effectsHeader";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        addr69:
                        BindingManager.executeBindings(this,"effectsHeader",this.effectsHeader);
                     }
                  }
               }
            }
            this.effectsHeader = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr69);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.paddingTop = 10;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr63);
            }
            addr63:
            _loc1_.mxmlContent = [this._ArchitectTemplate_Production_List2_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr83);
            }
            _loc1_.document = this;
            §§goto(addr83);
         }
         addr83:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_List2_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Production_ClassFactory2_c();
            if(_loc3_ || Boolean(this))
            {
               _loc1_.setStyle("skinClass",ArchitectImageValueSkin);
               if(_loc3_)
               {
                  _loc1_.id = "effectsList";
                  if(_loc2_)
                  {
                  }
                  addr81:
                  BindingManager.executeBindings(this,"effectsList",this.effectsList);
                  §§goto(addr87);
               }
               §§goto(addr71);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  addr71:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr87:
                  return _loc1_;
               }
               §§goto(addr81);
            }
         }
         this.effectsList = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr81);
      }
      
      private function _ArchitectTemplate_Production_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = ArchitectImageValueItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Production_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.right = 0;
               if(_loc3_)
               {
                  _loc1_.top = -10;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr71);
               }
               addr59:
               _loc1_.id = "effectFeatureButton";
               if(_loc3_)
               {
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr76:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        addr86:
                        BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
                     }
                     §§goto(addr92);
                  }
                  this.effectFeatureButton = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr86);
                  }
                  §§goto(addr92);
               }
               §§goto(addr76);
            }
         }
         _loc1_.addEventListener("click",this.__effectFeatureButton_click);
         if(_loc3_)
         {
            §§goto(addr59);
         }
         addr92:
         return _loc1_;
      }
      
      public function __effectFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleEffectFeatureClick();
         }
      }
      
      public function ___ArchitectTemplate_Production_Group1_creationComplete(param1:FlexEvent) : void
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._597326554buildNowButton;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._597326554buildNowButton = param1;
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
         addr62:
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
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._1364013995center = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         addr63:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1976000313constructionStepsComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"constructionStepsComponent",_loc2_,param1));
                  }
               }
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
               if(_loc4_ && _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._1253508016costComponent = param1;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr53);
         }
         addr72:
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
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1768900535effectFeatureButton = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
         addr63:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._490397341effectsGroup = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsGroup",_loc2_,param1));
         addr72:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1961361873effectsHeader = param1;
                  if(_loc4_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsHeader",_loc2_,param1));
         addr63:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1678527680effectsList = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsList",_loc2_,param1));
            }
         }
         addr77:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1684755691flavorText = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get productList() : List
      {
         return this._1491869139productList;
      }
      
      public function set productList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1491869139productList;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1491869139productList = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"productList",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get productsHeader() : PostitHeaderComponent
      {
         return this._657193711productsHeader;
      }
      
      public function set productsHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._657193711productsHeader;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._657193711productsHeader = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"productsHeader",_loc2_,param1));
         addr68:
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._294445069restrictionGfx;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._294445069restrictionGfx = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr55);
                  }
               }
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._505777645restrictionGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._505777645restrictionGroup = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr59);
            }
         }
         addr67:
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1516951929restrictionHeader = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
                  }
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._538066039restrictionName;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._538066039restrictionName = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
            }
         }
         addr73:
      }
   }
}

