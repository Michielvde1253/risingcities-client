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
   
   public class ArchitectTemplate_Commercial extends Group
   {
      public static const NAME:String = "ArchitectTemplate_Commercial";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         NAME = "ArchitectTemplate_Commercial";
      }
      
      private var _597326554buildNowButton:MultistateButton;
      
      private var _1364013995center:DetailsCenterComponent;
      
      private var _1976000313constructionStepsComponent:BuildingConstructionStepsComponent;
      
      private var _967769565consumerHeader:PostitHeaderComponent;
      
      private var _841105996consumerList:List;
      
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
      
      public function ArchitectTemplate_Commercial()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(_loc2_)
            {
            }
            addr86:
            this.addEventListener("creationComplete",this.___ArchitectTemplate_Commercial_Group1_creationComplete);
            §§goto(addr91);
         }
         mx_internal::_document = this;
         if(_loc2_ || Boolean(this))
         {
            this.percentWidth = 100;
            if(_loc2_)
            {
               this.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
               }
               addr91:
               return;
            }
            §§goto(addr86);
         }
         this.mxmlContent = [this._ArchitectTemplate_Commercial_HGroup1_c(),this._ArchitectTemplate_Commercial_Group2_c(),this._ArchitectTemplate_Commercial_VGroup2_c(),this._ArchitectTemplate_Commercial_Group3_c()];
         if(_loc1_ && Boolean(this))
         {
         }
         §§goto(addr86);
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
                  if(_loc2_)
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
         if(!_loc4_)
         {
            this.effectsHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            if(!(_loc4_ && _loc2_))
            {
               §§push(this.buildNowButton);
               if(_loc3_ || Boolean(this))
               {
                  §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
                  if(_loc4_ && _loc2_)
                  {
                  }
                  var _loc2_:Boolean;
                  this.restrictionFeatureButton.visible = _loc2_ = false;
                  this.restrictionFeatureButton.enabled = _loc2_;
                  §§goto(addr84);
               }
               §§goto(addr77);
            }
            this.consumerHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.consumes");
            if(_loc3_)
            {
               this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
               if(_loc3_)
               {
                  addr77:
                  §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
                  if(!_loc4_)
                  {
                     §§goto(addr84);
                  }
                  addr84:
                  if(_loc3_ || _loc2_)
                  {
                     this.setupCenter();
                     if(_loc4_ && _loc3_)
                     {
                     }
                  }
                  return;
                  §§push(this.buildNowButton);
               }
            }
            §§goto(addr84);
         }
         this.updateAll();
         §§goto(addr84);
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            dispatchEvent(new Event("effectFeatureClick"));
         }
      }
      
      private function handleBuildClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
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
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         this._veryData = param1;
         if(_loc2_ || _loc2_)
         {
            invalidateProperties();
         }
         addr40:
      }
      
      private function updateAll() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this.flavorText);
            §§push(LocaUtils);
            §§push("rcl.playfielditems.shortdescription");
            §§push("rcl.playfielditems.shortdescription.");
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() + this._data.configObj.localeId);
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(_loc1_)
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop() != "")
                  {
                     §§goto(addr338);
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr162);
                  §§push(false);
               }
               §§goto(addr210);
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
            }
            §§push(this.costComponent);
            if(!_loc2_)
            {
               §§push("noCosts");
               if(_loc1_ || _loc1_)
               {
                  §§pop().currentState = §§pop();
                  if(!_loc2_)
                  {
                     §§goto(addr236);
                  }
                  §§goto(addr286);
               }
               §§goto(addr259);
            }
            §§goto(addr213);
         }
         this.effectsList.dataProvider = this._veryData.consequenceVOList;
         if(_loc1_ || _loc1_)
         {
            addr338:
            if(!_loc2_)
            {
               §§push(this.restrictionGfx);
               if(_loc1_ || _loc2_)
               {
                  addr119:
                  §§push(this._veryData);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(§§pop().buildableLandVO);
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(§§pop().visualLibName);
                        if(_loc1_)
                        {
                           §§pop().dynaLibName = §§pop();
                           if(_loc1_ || Boolean(this))
                           {
                              §§push(this.restrictionGfx);
                              if(_loc1_ || Boolean(this))
                              {
                                 §§push(this._veryData);
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop().buildableLandVO);
                                    if(_loc1_)
                                    {
                                       §§push(§§pop().visualName);
                                       if(_loc1_)
                                       {
                                       }
                                       addr121:
                                       §§pop().toolTip = §§pop();
                                       if(_loc1_ || Boolean(this))
                                       {
                                          this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                                          if(_loc1_)
                                          {
                                             §§push(this.restrictionGroup);
                                             if(_loc1_ || Boolean(this))
                                             {
                                                §§push(true);
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(!_loc2_)
                                                   {
                                                      addr172:
                                                      §§push(this._data);
                                                      if(_loc1_)
                                                      {
                                                         §§push(§§pop().state);
                                                         if(_loc1_)
                                                         {
                                                            §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                            if(!_loc2_)
                                                            {
                                                               §§push(§§pop() == §§pop());
                                                               if(!(_loc2_ && _loc1_))
                                                               {
                                                                  if(!§§pop())
                                                                  {
                                                                     if(_loc1_ || _loc2_)
                                                                     {
                                                                     }
                                                                     addr278:
                                                                     if(!§§pop())
                                                                     {
                                                                        if(_loc1_ || _loc2_)
                                                                        {
                                                                           addr286:
                                                                           §§push(this.constructionStepsComponent);
                                                                           if(_loc1_)
                                                                           {
                                                                              §§push("noSteps");
                                                                              if(_loc1_)
                                                                              {
                                                                                 §§pop().currentState = §§pop();
                                                                                 if(_loc2_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr307:
                                                                                 §§pop().currentState = §§pop();
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    §§push(this.constructionStepsComponent);
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                        addr346:
                                                                        this.setTooltips();
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(this.constructionStepsComponent);
                                                                        if(!(_loc2_ && _loc2_))
                                                                        {
                                                                           §§goto(addr307);
                                                                           §§push("hasSteps");
                                                                        }
                                                                     }
                                                                     §§pop().setData(this._veryData.materialVOList);
                                                                     if(_loc1_)
                                                                     {
                                                                     }
                                                                  }
                                                                  addr213:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc1_ || _loc2_)
                                                                     {
                                                                     }
                                                                     addr236:
                                                                     §§push(this.costComponent);
                                                                     if(!(_loc2_ && Boolean(this)))
                                                                     {
                                                                        §§pop().invalidateProperties();
                                                                        if(_loc2_ && _loc1_)
                                                                        {
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        addr259:
                                                                        §§pop().currentState = "hasCosts";
                                                                        addr258:
                                                                        if(_loc1_)
                                                                        {
                                                                           §§push(this.costComponent);
                                                                        }
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(this.costComponent);
                                                                     if(_loc1_)
                                                                     {
                                                                        §§goto(addr258);
                                                                     }
                                                                  }
                                                                  §§pop().setData(this._veryData.costVOList);
                                                                  if(!(_loc2_ && Boolean(this)))
                                                                  {
                                                                     addr275:
                                                                     §§push(this._data);
                                                                  }
                                                                  §§goto(addr346);
                                                               }
                                                               §§pop();
                                                               if(!_loc2_)
                                                               {
                                                                  §§push(this._data);
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§push(§§pop().state);
                                                                  }
                                                               }
                                                               §§goto(addr286);
                                                            }
                                                            addr210:
                                                            §§push(§§pop() == §§pop());
                                                            if(_loc1_)
                                                            {
                                                               §§goto(addr213);
                                                            }
                                                            §§goto(addr278);
                                                         }
                                                      }
                                                      §§goto(addr278);
                                                      §§push(§§pop().hasConstructionSteps);
                                                   }
                                                   §§goto(addr275);
                                                }
                                                §§goto(addr348);
                                             }
                                             addr162:
                                             §§pop().visible = §§pop();
                                             if(!_loc2_)
                                             {
                                                §§goto(addr172);
                                             }
                                             §§goto(addr348);
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                           addr115:
                           §§push(this.restrictionGfx);
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(!_loc2_)
                        {
                           §§goto(addr115);
                        }
                        §§goto(addr286);
                     }
                     addr120:
                     §§goto(addr121);
                     §§push(§§pop().toolTip);
                  }
                  §§goto(addr120);
                  §§push(§§pop().buildableLandVO);
               }
               §§goto(addr119);
               §§push(this._veryData);
            }
            this.consumerList.dataProvider = this._veryData.outcomeVOList;
            if(!_loc2_)
            {
               §§goto(addr346);
            }
            §§goto(addr348);
         }
         addr348:
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._veryData = param1;
            if(!_loc2_)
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
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowLeft"));
         if(!(_loc6_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight"));
         if(!_loc6_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!(_loc6_ && _loc2_))
         {
            §§push(this.center);
            if(_loc5_ || _loc2_)
            {
               §§push("tooltipLeftScroll");
               if(_loc5_ || _loc1_)
               {
                  addr68:
                  §§push(_loc1_);
                  if(!_loc6_)
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     if(_loc5_)
                     {
                        §§push(this.center);
                     }
                  }
                  §§pop().setStyle(§§pop(),§§pop());
               }
               addr67:
               §§goto(addr68);
               §§push(_loc2_);
            }
            §§goto(addr67);
            §§push("tooltipRightScroll");
         }
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.products.arrowLeft"));
         if(!(_loc6_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.products.arrowRight"));
         if(!_loc6_)
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         if(!_loc6_)
         {
            this.consumerList.setStyle("tooltipLeft",_loc3_);
            if(_loc5_)
            {
            }
            addr113:
            this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
            if(!(_loc6_ && _loc2_))
            {
               §§push(this._data);
               if(_loc5_)
               {
                  §§push(§§pop().permissionBuyable);
                  if(!_loc6_)
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        if(§§pop())
                        {
                           if(_loc6_ && _loc1_)
                           {
                           }
                        }
                        §§goto(addr160);
                     }
                  }
                  §§pop();
                  if(_loc5_ || _loc3_)
                  {
                  }
                  §§goto(addr189);
               }
               §§goto(addr156);
            }
            addr156:
            §§push(§§pop().locked);
            if(_loc5_)
            {
               §§push(!§§pop());
            }
            addr160:
            if(§§pop())
            {
               if(_loc5_ || _loc1_)
               {
               }
               §§goto(addr196);
            }
            this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
            if(_loc5_ || Boolean(this))
            {
               addr189:
               this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
            }
            addr196:
            return;
            §§push(this._data);
         }
         this.consumerList.setStyle("tooltipRight",_loc4_);
         if(_loc5_)
         {
            §§goto(addr113);
         }
         §§goto(addr189);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.commitProperties();
            if(!(_loc1_ && _loc1_))
            {
               this.setupCenter();
               if(_loc2_)
               {
               }
            }
            this.setTooltips();
            if(_loc2_ || _loc1_)
            {
               this.updateAll();
            }
         }
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || _loc1_)
         {
            §§push(this._data);
            if(_loc4_)
            {
               §§push(§§pop().state);
               if(_loc4_)
               {
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(!(_loc5_ && _loc1_))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc5_ && _loc1_))
                        {
                           §§push(this.buildNowButton);
                           if(!(_loc5_ && _loc1_))
                           {
                              §§push(true);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§pop().enabled = §§pop();
                                 if(_loc4_ || _loc3_)
                                 {
                                    §§push(this.buildNowButton);
                                    if(_loc4_ || Boolean(this))
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(_loc4_ || _loc2_)
                                       {
                                          §§pop().label = §§pop();
                                          if(_loc5_)
                                          {
                                          }
                                          addr324:
                                          §§push(this.buildNowButton);
                                          if(!(_loc5_ && Boolean(this)))
                                          {
                                             addr333:
                                             §§push(true);
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§pop().showSparkle = §§pop();
                                                if(_loc4_)
                                                {
                                                   addr344:
                                                   §§push(this.buildNowButton);
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                                      if(!_loc5_)
                                                      {
                                                         §§pop().toolTip = §§pop();
                                                         if(_loc5_ && _loc2_)
                                                         {
                                                            addr376:
                                                            §§push(this.buildNowButton);
                                                            if(_loc4_)
                                                            {
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr367:
                                                         }
                                                      }
                                                      addr419:
                                                      §§pop().toolTip = §§pop();
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      addr486:
                                                      §§push(this.buildNowButton);
                                                      if(!(_loc5_ && _loc3_))
                                                      {
                                                         addr495:
                                                         §§push(this._data);
                                                         if(!(_loc5_ && Boolean(this)))
                                                         {
                                                            addr504:
                                                            §§push(§§pop().userCanAfford);
                                                            if(!_loc5_)
                                                            {
                                                               §§push(!§§pop());
                                                               if(_loc4_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc4_)
                                                                  {
                                                                     addr513:
                                                                     if(§§pop())
                                                                     {
                                                                        §§goto(addr554);
                                                                     }
                                                                     addr535:
                                                                     §§push(§§pop());
                                                                  }
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc5_ && Boolean(this))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr554:
                                                                  §§goto(addr553);
                                                               }
                                                            }
                                                         }
                                                         §§push(§§pop().state == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                         if(_loc4_)
                                                         {
                                                            addr553:
                                                            if(_loc4_ || _loc3_)
                                                            {
                                                               addr521:
                                                               §§pop();
                                                               if(_loc5_)
                                                               {
                                                               }
                                                               §§push(this._data);
                                                            }
                                                            §§pop().showPlus = !§§pop();
                                                            §§goto(addr555);
                                                         }
                                                         §§goto(addr554);
                                                      }
                                                      §§push(Boolean(this.buildNowButton.enabled));
                                                      if(_loc4_ || _loc3_)
                                                      {
                                                         §§goto(addr535);
                                                      }
                                                   }
                                                   addr463:
                                                   §§push(this._data);
                                                   if(!(_loc5_ && _loc2_))
                                                   {
                                                      §§push(§§pop().locked);
                                                      if(_loc4_)
                                                      {
                                                         §§push(!§§pop());
                                                         if(!(_loc5_ && Boolean(_loc1_)))
                                                         {
                                                            §§goto(addr483);
                                                         }
                                                         §§goto(addr554);
                                                      }
                                                      §§goto(addr535);
                                                   }
                                                   §§goto(addr504);
                                                }
                                                addr422:
                                                §§push(this.buildNowButton);
                                                if(!(_loc5_ && Boolean(this)))
                                                {
                                                   addr431:
                                                   §§push(this.buildNowButton);
                                                   if(!(_loc5_ && _loc2_))
                                                   {
                                                      §§push(Boolean(§§pop().enabled));
                                                      if(!(_loc5_ && _loc3_))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc4_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc4_ || Boolean(this))
                                                               {
                                                                  §§pop();
                                                                  if(!_loc5_)
                                                                  {
                                                                     §§goto(addr463);
                                                                  }
                                                               }
                                                               §§goto(addr554);
                                                            }
                                                            addr483:
                                                            §§pop().enabled = §§pop();
                                                            if(_loc4_)
                                                            {
                                                               §§goto(addr486);
                                                            }
                                                            addr555:
                                                            var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                                            var _loc2_:* = false;
                                                            if(_loc4_)
                                                            {
                                                               §§push(this._data);
                                                               if(!(_loc5_ && Boolean(this)))
                                                               {
                                                                  §§push(§§pop().permissionBuyable);
                                                                  if(_loc4_)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        addr622:
                                                                        if(_loc4_ || _loc3_)
                                                                        {
                                                                           §§push(this._data);
                                                                        }
                                                                        this.center.data = _loc1_;
                                                                     }
                                                                     addr611:
                                                                     _loc1_.blueprintVO = this._data;
                                                                     if(_loc4_ || _loc2_)
                                                                     {
                                                                        §§goto(addr622);
                                                                     }
                                                                  }
                                                                  addr608:
                                                                  _loc2_ = §§pop();
                                                                  if(!_loc5_)
                                                                  {
                                                                     §§goto(addr611);
                                                                  }
                                                               }
                                                               if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                                               {
                                                                  if(!(_loc5_ && Boolean(_loc1_)))
                                                                  {
                                                                     §§goto(addr608);
                                                                     §§push(true);
                                                                  }
                                                                  §§goto(addr622);
                                                               }
                                                               §§goto(addr611);
                                                            }
                                                            return;
                                                         }
                                                         §§goto(addr513);
                                                      }
                                                      §§goto(addr521);
                                                   }
                                                   §§goto(addr486);
                                                }
                                                §§goto(addr495);
                                             }
                                             §§pop();
                                             §§goto(addr521);
                                          }
                                          addr381:
                                          §§pop().imageNameRight = "layer_cc_icon";
                                          addr380:
                                          if(!(_loc5_ && _loc3_))
                                          {
                                             §§push(this.buildNowButton);
                                             if(!_loc5_)
                                             {
                                                §§push(false);
                                                if(_loc4_ || Boolean(_loc1_))
                                                {
                                                }
                                                §§goto(addr513);
                                             }
                                             §§goto(addr521);
                                          }
                                          §§goto(addr422);
                                       }
                                       addr107:
                                       §§pop().toolTip = §§pop();
                                       if(_loc4_)
                                       {
                                          §§push(this.buildNowButton);
                                          if(_loc4_ || Boolean(_loc1_))
                                          {
                                             §§push("button_icon_build");
                                             if(!_loc5_)
                                             {
                                                §§pop().imageNameLeft = §§pop();
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(!(_loc5_ && _loc3_))
                                                   {
                                                      §§push("gui_popups_paperPopup");
                                                      if(_loc4_)
                                                      {
                                                         §§pop().libNameLeft = §§pop();
                                                         if(!_loc5_)
                                                         {
                                                            §§push(this.buildNowButton);
                                                            if(_loc4_)
                                                            {
                                                               addr149:
                                                               §§push(this.buildNowButton);
                                                               if(_loc4_)
                                                               {
                                                                  §§push("");
                                                                  if(_loc4_)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(!_loc5_)
                                                                     {
                                                                        var _loc3_:* = §§pop();
                                                                        addr255:
                                                                        if(!_loc5_)
                                                                        {
                                                                           §§pop().libNameRight = §§pop();
                                                                           if(!(_loc5_ && _loc2_))
                                                                           {
                                                                              §§push(_loc3_);
                                                                              if(!(_loc5_ && Boolean(_loc1_)))
                                                                              {
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    §§pop().imageNameRight = §§pop();
                                                                                    if(_loc5_)
                                                                                    {
                                                                                       addr214:
                                                                                       §§push(this.buildNowButton);
                                                                                       if(_loc4_ || _loc3_)
                                                                                       {
                                                                                          §§push("gui_resources_icons");
                                                                                          if(_loc4_ || _loc3_)
                                                                                          {
                                                                                             §§pop().libNameRight = §§pop();
                                                                                             if(_loc4_)
                                                                                             {
                                                                                                §§push(this.buildNowButton);
                                                                                                if(_loc4_ || _loc2_)
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr431);
                                                                                             }
                                                                                             §§goto(addr486);
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr380);
                                                                                    }
                                                                                    §§goto(addr422);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr206:
                                                                                    §§pop().label = §§pop();
                                                                                    if(_loc4_ || Boolean(_loc1_))
                                                                                    {
                                                                                       §§goto(addr214);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              addr257:
                                                                              if(_loc5_)
                                                                              {
                                                                              }
                                                                              §§goto(addr495);
                                                                           }
                                                                           addr256:
                                                                           §§goto(addr257);
                                                                           §§push(_loc3_);
                                                                        }
                                                                        §§pop().libNameLeft = §§pop();
                                                                        §§goto(addr256);
                                                                     }
                                                                     addr254:
                                                                     _loc3_ = §§pop();
                                                                     §§goto(addr255);
                                                                  }
                                                                  addr253:
                                                                  §§goto(addr254);
                                                                  §§push(§§pop());
                                                               }
                                                               §§goto(addr486);
                                                            }
                                                            §§goto(addr333);
                                                         }
                                                         §§goto(addr422);
                                                      }
                                                      addr321:
                                                      §§pop().imageNameRight = §§pop();
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      §§goto(addr422);
                                                   }
                                                   else
                                                   {
                                                      addr199:
                                                      §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                                                      if(!_loc5_)
                                                      {
                                                         §§goto(addr206);
                                                      }
                                                   }
                                                   §§pop().imageNameLeft = §§pop();
                                                   if(_loc5_ && _loc3_)
                                                   {
                                                   }
                                                   §§goto(addr376);
                                                }
                                                §§goto(addr344);
                                             }
                                             §§goto(addr381);
                                          }
                                          §§goto(addr486);
                                       }
                                       §§goto(addr324);
                                    }
                                    addr101:
                                    §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                    if(!_loc5_)
                                    {
                                       §§goto(addr107);
                                    }
                                    §§goto(addr495);
                                 }
                                 §§push(this._data);
                                 if(_loc5_ && _loc2_)
                                 {
                                 }
                                 addr370:
                                 if(§§pop().state == BlueprintVo.STATE_PERMISSION_AVAILABLE)
                                 {
                                    if(_loc4_)
                                    {
                                       §§goto(addr376);
                                    }
                                    §§goto(addr486);
                                 }
                                 §§goto(addr422);
                              }
                              §§pop().showSparkle = §§pop();
                              if(_loc4_ || Boolean(this))
                              {
                              }
                              §§goto(addr554);
                           }
                           addr413:
                           §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                           if(!_loc5_)
                           {
                              §§goto(addr419);
                           }
                           §§goto(addr495);
                        }
                        §§push(this.buildNowButton);
                        if(!_loc5_)
                        {
                           §§goto(addr413);
                        }
                        §§goto(addr419);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(!_loc5_)
                        {
                           §§push(true);
                           if(_loc4_)
                           {
                              §§pop().enabled = §§pop();
                              if(_loc4_)
                              {
                                 §§push(this.buildNowButton);
                                 if(_loc4_)
                                 {
                                    §§goto(addr199);
                                 }
                                 §§goto(addr431);
                              }
                              §§goto(addr324);
                           }
                           §§goto(addr333);
                        }
                     }
                     §§push(this.buildNowButton);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§goto(addr253);
                        §§push("");
                     }
                     §§goto(addr419);
                  }
                  addr294:
                  if(§§pop() == §§pop())
                  {
                     if(_loc4_)
                     {
                        §§push(this.buildNowButton);
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§push("dd_button_icon");
                           if(_loc4_ || Boolean(this))
                           {
                              §§goto(addr321);
                           }
                           §§goto(addr324);
                        }
                        §§goto(addr495);
                     }
                     §§goto(addr367);
                  }
                  else
                  {
                     §§goto(addr370);
                     §§push(this._data);
                  }
                  §§goto(addr422);
               }
               addr285:
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(_loc4_ || Boolean(_loc1_))
               {
                  §§goto(addr294);
               }
               §§goto(addr370);
            }
            §§push(§§pop().state);
            if(_loc4_ || _loc3_)
            {
               §§goto(addr285);
            }
            §§goto(addr370);
         }
         §§push(this.buildNowButton);
         if(!(_loc5_ && _loc2_))
         {
            §§goto(addr101);
         }
         §§goto(addr149);
      }
      
      private function _ArchitectTemplate_Commercial_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc3_)
            {
            }
            _loc1_.verticalAlign = "middle";
            §§goto(addr40);
         }
         _loc1_.height = 25;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr40);
         }
         addr40:
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.top = -9;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_LocaLabel1_i()];
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.maxWidth = 690;
            if(!_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_)
               {
               }
               §§goto(addr78);
            }
            addr73:
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr78);
            }
            §§goto(addr88);
         }
         _loc1_.styleName = "flavorText";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "flavorText";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr73);
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr88);
         }
         addr78:
         this.flavorText = _loc1_;
         if(_loc2_ || _loc2_)
         {
            addr88:
            BindingManager.executeBindings(this,"flavorText",this.flavorText);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_Group2_c() : Group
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
               if(_loc3_)
               {
               }
            }
            _loc1_.left = 4;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.bottom = 10;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_StickyNoteComponent1_i(),this._ArchitectTemplate_Commercial_BuildingCostComponent1_i(),this._ArchitectTemplate_Commercial_BuildingConstructionStepsComponent1_i()];
                  if(_loc3_)
                  {
                  }
               }
               addr74:
               _loc1_.document = this;
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr74);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.width = 226;
            if(!_loc3_)
            {
               _loc1_.top = 88;
               if(_loc2_)
               {
                  _loc1_.height = 120;
                  if(_loc2_)
                  {
                     _loc1_.left = 8;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr56:
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Commercial_Array4_c);
                     if(_loc2_)
                     {
                        _loc1_.id = "restrictionGroup";
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr86:
                  this.restrictionGroup = _loc1_;
                  if(_loc2_ || _loc3_)
                  {
                     BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
                  }
               }
               §§goto(addr102);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr102);
               }
            }
            §§goto(addr86);
         }
         _loc1_.visible = false;
         if(_loc2_)
         {
            §§goto(addr56);
         }
         addr102:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_Array4_c() : Array
      {
         return [this._ArchitectTemplate_Commercial_DynamicImageButton1_i(),this._ArchitectTemplate_Commercial_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_Commercial_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 0;
               if(!_loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
               if(_loc3_ || _loc2_)
               {
               }
               addr101:
               this.restrictionFeatureButton = _loc1_;
               if(_loc3_)
               {
                  addr106:
                  BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
               }
               §§goto(addr112);
            }
            _loc1_.id = "restrictionFeatureButton";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr106);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
            }
            addr112:
            return _loc1_;
         }
         §§goto(addr101);
      }
      
      public function __restrictionFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleRestrictionFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_Commercial_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.top = 9;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_PostitHeaderComponent1_i(),this._ArchitectTemplate_Commercial_HGroup2_c()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr81);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc3_)
         {
            _loc1_.id = "restrictionHeader";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr75);
                  }
               }
            }
         }
         this.restrictionHeader = _loc1_;
         if(_loc3_ || _loc2_)
         {
            BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
         }
         addr75:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalAlign = "left";
            if(_loc3_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_BriskImageDynaLib1_i(),this._ArchitectTemplate_Commercial_LocaLabel2_i()];
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr80);
         }
         _loc1_.document = this;
         addr80:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
         if(!(_loc2_ && _loc3_))
         {
            addr42:
            _loc1_.id = "restrictionGfx";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.restrictionGfx = _loc1_;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr85);
            }
            BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!_loc3_)
            {
               _loc1_.id = "restrictionName";
               if(!(_loc3_ && Boolean(this)))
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
                     addr63:
                     BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
                  }
               }
            }
            §§goto(addr69);
         }
         this.restrictionName = _loc1_;
         if(_loc2_)
         {
            §§goto(addr63);
         }
         addr69:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.top = 0;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.height = 115;
            if(!_loc2_)
            {
               _loc1_.id = "costComponent";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr79:
               BindingManager.executeBindings(this,"costComponent",this.costComponent);
            }
            §§goto(addr85);
         }
         this.costComponent = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         addr85:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_BuildingConstructionStepsComponent1_i() : BuildingConstructionStepsComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingConstructionStepsComponent = new BuildingConstructionStepsComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.height = 130;
               if(_loc3_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr51);
         }
         _loc1_.bottom = -10;
         if(!_loc3_)
         {
            _loc1_.id = "constructionStepsComponent";
            if(!_loc3_)
            {
               addr51:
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
               this.constructionStepsComponent = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr78);
         }
         addr78:
         BindingManager.executeBindings(this,"constructionStepsComponent",this.constructionStepsComponent);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.left = 240;
            if(_loc2_)
            {
               _loc1_.right = 220;
               if(!_loc3_)
               {
                  _loc1_.height = 300;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.bottom = 15;
                     if(_loc2_)
                     {
                     }
                     addr61:
                     _loc1_.gap = 15;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_DetailsCenterComponent1_i(),this._ArchitectTemplate_Commercial_MultistateButton1_i()];
                        if(_loc3_)
                        {
                        }
                        §§goto(addr95);
                     }
                  }
               }
               _loc1_.verticalAlign = "top";
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc3_)
                  {
                     §§goto(addr61);
                  }
               }
               §§goto(addr95);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr95:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "center";
            if(_loc3_)
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         this.center = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr69);
         }
         addr69:
         BindingManager.executeBindings(this,"center",this.center);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.width = 204;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(!_loc3_)
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "buildNowButton";
                     if(_loc2_)
                     {
                     }
                     addr88:
                     BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
                     §§goto(addr94);
                  }
               }
            }
            addr73:
            _loc1_.document = this;
            if(!_loc3_)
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
            §§goto(addr88);
         }
         addr78:
         this.buildNowButton = _loc1_;
         if(_loc2_ || _loc3_)
         {
         }
         addr94:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 220;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 290;
               if(_loc2_)
               {
                  _loc1_.right = -4;
                  if(_loc2_)
                  {
                  }
                  addr82:
                  _loc1_.document = this;
               }
               §§goto(addr85);
            }
            _loc1_.bottom = 30;
            if(_loc3_)
            {
            }
            §§goto(addr82);
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_StickyNoteComponent2_c(),this._ArchitectTemplate_Commercial_StickyNoteComponent3_c()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr82);
      }
      
      private function _ArchitectTemplate_Commercial_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.height = 130;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.tapeLeft = true;
                     if(_loc2_)
                     {
                     }
                  }
                  addr101:
                  _loc1_.document = this;
               }
            }
            §§goto(addr104);
         }
         _loc1_.tapeRight = true;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Commercial_Array9_c);
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr104:
               return _loc1_;
            }
         }
         §§goto(addr101);
      }
      
      private function _ArchitectTemplate_Commercial_Array9_c() : Array
      {
         return [this._ArchitectTemplate_Commercial_VGroup3_c()];
      }
      
      private function _ArchitectTemplate_Commercial_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_PostitHeaderComponent2_i(),this._ArchitectTemplate_Commercial_List1_i()];
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr48);
         }
         _loc1_.document = this;
         addr48:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "consumerHeader";
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
         }
         this.consumerHeader = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr68);
         }
         addr68:
         BindingManager.executeBindings(this,"consumerHeader",this.consumerHeader);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!_loc3_)
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Commercial_ClassFactory1_c();
            if(_loc2_)
            {
               _loc1_.setStyle("skinClass",ArchitectNeedsSkin);
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "consumerList";
                  if(_loc2_)
                  {
                  }
                  addr80:
                  BindingManager.executeBindings(this,"consumerList",this.consumerList);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr80);
            }
            this.consumerList = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr80);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || _loc3_)
         {
            _loc1_.generator = ArchitectNeedItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_StickyNoteComponent3_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.height = 150;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.bottom = 0;
                  if(_loc3_)
                  {
                     _loc1_.tapeTop = true;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Commercial_Array11_c);
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr95);
               }
            }
         }
         _loc1_.document = this;
         addr95:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_Array11_c() : Array
      {
         return [this._ArchitectTemplate_Commercial_VGroup4_i(),this._ArchitectTemplate_Commercial_DynamicImageButton2_i()];
      }
      
      private function _ArchitectTemplate_Commercial_VGroup4_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.paddingTop = 5;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_PostitHeaderComponent3_i(),this._ArchitectTemplate_Commercial_HGroup3_c()];
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr55);
            }
            _loc1_.id = "effectsGroup";
            if(!(_loc3_ && _loc2_))
            {
               addr55:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
               this.effectsGroup = _loc1_;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr88);
         }
         BindingManager.executeBindings(this,"effectsGroup",this.effectsGroup);
         addr88:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_PostitHeaderComponent3_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "effectsHeader";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        addr74:
                        BindingManager.executeBindings(this,"effectsHeader",this.effectsHeader);
                     }
                  }
               }
            }
            this.effectsHeader = _loc1_;
            if(_loc3_)
            {
               §§goto(addr74);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.paddingTop = 10;
                  if(_loc2_)
                  {
                  }
                  addr66:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr79);
               }
               _loc1_.document = this;
               addr79:
               return _loc1_;
            }
         }
         _loc1_.mxmlContent = [this._ArchitectTemplate_Commercial_List2_i()];
         if(_loc2_ && _loc3_)
         {
         }
         §§goto(addr66);
      }
      
      private function _ArchitectTemplate_Commercial_List2_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_)
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Commercial_ClassFactory2_c();
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.setStyle("skinClass",ArchitectImageValueSkin);
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "effectsList";
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               this.effectsList = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr97);
            }
         }
         BindingManager.executeBindings(this,"effectsList",this.effectsList);
         addr97:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = ArchitectImageValueItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Commercial_DynamicImageButton2_i() : DynamicImageButton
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
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.top = -10;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr97);
               }
               §§goto(addr76);
            }
            addr59:
            _loc1_.id = "effectFeatureButton";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr76:
                     _loc1_.document = this;
                     if(!(_loc2_ && _loc2_))
                     {
                        addr86:
                        this.effectFeatureButton = _loc1_;
                        if(!_loc2_)
                        {
                           BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
                        }
                     }
                     §§goto(addr97);
                  }
                  addr97:
                  return _loc1_;
               }
            }
            §§goto(addr86);
         }
         _loc1_.addEventListener("click",this.__effectFeatureButton_click);
         if(_loc3_)
         {
            §§goto(addr59);
         }
         §§goto(addr76);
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
      
      public function ___ArchitectTemplate_Commercial_Group1_creationComplete(param1:FlexEvent) : void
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._597326554buildNowButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._597326554buildNowButton = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         §§goto(addr59);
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
               if(_loc3_ && _loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1364013995center = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get constructionStepsComponent() : BuildingConstructionStepsComponent
      {
         return this._1976000313constructionStepsComponent;
      }
      
      public function set constructionStepsComponent(param1:BuildingConstructionStepsComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1976000313constructionStepsComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1976000313constructionStepsComponent = param1;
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"constructionStepsComponent",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get consumerHeader() : PostitHeaderComponent
      {
         return this._967769565consumerHeader;
      }
      
      public function set consumerHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._967769565consumerHeader;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._967769565consumerHeader = param1;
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"consumerHeader",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get consumerList() : List
      {
         return this._841105996consumerList;
      }
      
      public function set consumerList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._841105996consumerList;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"consumerList",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._841105996consumerList = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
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
               if(_loc3_ || Boolean(this))
               {
                  this._1253508016costComponent = param1;
                  if(!(_loc4_ && _loc3_))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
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
               if(!_loc3_)
               {
                  this._1768900535effectFeatureButton = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
                  }
               }
            }
         }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._490397341effectsGroup = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsGroup",_loc2_,param1));
         addr68:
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1961361873effectsHeader = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsHeader",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsList() : List
      {
         return this._1678527680effectsList;
      }
      
      public function set effectsList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1678527680effectsList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1678527680effectsList = param1;
                  if(!_loc3_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsList",_loc2_,param1));
         addr51:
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
               if(!_loc4_)
               {
                  this._1684755691flavorText = param1;
                  if(!_loc4_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
         addr62:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr77);
         }
         this._188635812restrictionFeatureButton = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionFeatureButton",_loc2_,param1));
               }
            }
         }
         addr77:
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._294445069restrictionGfx = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
         addr73:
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
               if(_loc3_)
               {
                  this._505777645restrictionGroup = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
                  }
               }
            }
         }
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1516951929restrictionHeader = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._538066039restrictionName = param1;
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
         addr68:
      }
   }
}

