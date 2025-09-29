package net.bigpoint.cityrama.view.architectBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.CenterItemDataVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.VerifiedBlueprintVo;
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
   import spark.components.VGroup;
   
   public class ArchitectTemplate_MysteryBuilding extends Group
   {
      public static const NAME:String = "ArchitectTemplate_MysteryBuilding";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || ArchitectTemplate_MysteryBuilding)
      {
         NAME = "ArchitectTemplate_MysteryBuilding";
      }
      
      private var _597326554buildNowButton:MultistateButton;
      
      private var _1364013995center:DetailsCenterComponent;
      
      private var _1253508016costComponent:BuildingCostComponent;
      
      private var _792695813exclusiveGfx:BriskImageDynaLib;
      
      private var _1443651893exclusiveHeader:PostitHeaderComponent;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _188635812restrictionFeatureButton:DynamicImageButton;
      
      private var _294445069restrictionGfx:BriskImageDynaLib;
      
      private var _505777645restrictionGroup:StickyNoteComponent;
      
      private var _1516951929restrictionHeader:PostitHeaderComponent;
      
      private var _538066039restrictionName:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintVo;
      
      private var _veryData:VerifiedBlueprintVo;
      
      public function ArchitectTemplate_MysteryBuilding()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr46);
            }
         }
         this.percentWidth = 100;
         if(_loc2_)
         {
            §§goto(addr46);
         }
         addr46:
         this.percentHeight = 100;
         if(_loc2_ || _loc1_)
         {
            this.mxmlContent = [this._ArchitectTemplate_MysteryBuilding_HGroup1_c(),this._ArchitectTemplate_MysteryBuilding_Group2_c(),this._ArchitectTemplate_MysteryBuilding_VGroup2_c(),this._ArchitectTemplate_MysteryBuilding_VGroup3_c()];
            if(_loc1_)
            {
            }
            §§goto(addr81);
         }
         this.addEventListener("creationComplete",this.___ArchitectTemplate_MysteryBuilding_Group1_creationComplete);
         addr81:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr49);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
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
            this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
            if(!(_loc4_ && Boolean(this)))
            {
               this.exclusiveHeader.text = LocaUtils.getString("rcl.booklayer.mystery","rcl.booklayer.mystery.rewardtitle");
               if(_loc4_)
               {
               }
               §§goto(addr90);
            }
            §§push(this.buildNowButton);
            if(_loc3_)
            {
               §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
               if(_loc3_)
               {
                  §§push(this.buildNowButton);
               }
               §§goto(addr90);
            }
            §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
            if(_loc3_)
            {
            }
            §§goto(addr94);
         }
         var _loc2_:Boolean;
         this.restrictionFeatureButton.includeInLayout = _loc2_ = false;
         this.restrictionFeatureButton.visible = _loc2_;
         if(_loc3_ || _loc2_)
         {
            addr90:
            this.setupCenter();
            if(!_loc4_)
            {
               addr94:
               this.updateAll();
            }
            return;
         }
         §§goto(addr94);
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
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
         if(_loc2_ || Boolean(this))
         {
            dispatchEvent(new Event("restrictionFeatureClick"));
         }
      }
      
      public function setData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._data = param1.bluePrintVO;
            if(_loc2_ || _loc2_)
            {
               this._veryData = param1;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr50);
         }
         invalidateProperties();
         addr50:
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
            if(!_loc1_)
            {
               §§push(§§pop() + this._data.configObj.localeId);
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(!_loc1_)
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(_loc2_ || _loc1_)
               {
                  if(§§pop() != "")
                  {
                     addr228:
                     if(_loc2_)
                     {
                        §§push(this.restrictionGfx);
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(this._veryData);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(§§pop().buildableLandVO);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§push(§§pop().visualLibName);
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    §§goto(addr217);
                                 }
                                 addr122:
                                 §§pop().toolTip = §§pop();
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr277);
                                 }
                              }
                              addr121:
                              §§goto(addr122);
                              §§push(§§pop().toolTip);
                           }
                           §§push(§§pop().buildableLandVO);
                           if(!(_loc1_ && _loc2_))
                           {
                              §§push(§§pop().visualName);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!_loc1_)
                                 {
                                    §§push(this.restrictionGfx);
                                 }
                                 §§goto(addr243);
                              }
                              §§goto(addr122);
                           }
                           §§goto(addr121);
                        }
                        §§goto(addr120);
                        §§push(this._veryData);
                     }
                     §§push(this.costComponent);
                     if(!_loc1_)
                     {
                        §§push("noCosts");
                        if(_loc2_)
                        {
                           §§pop().currentState = §§pop();
                           if(!(_loc1_ && _loc2_))
                           {
                              §§goto(addr243);
                           }
                           §§goto(addr264);
                        }
                     }
                     §§goto(addr261);
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  addr165:
                  §§pop().visible = false;
                  addr164:
                  if(!(_loc1_ && Boolean(this)))
                  {
                     addr173:
                     §§push(this._data);
                     if(_loc2_ || _loc1_)
                     {
                        §§push(§§pop().state);
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        addr217:
                        §§goto(addr216);
                     }
                     addr216:
                     addr214:
                     addr220:
                     addr219:
                     if(!_loc1_)
                     {
                        §§push(this.restrictionGfx);
                        if(_loc2_)
                        {
                           §§push(this._veryData);
                           if(_loc2_ || _loc2_)
                           {
                           }
                           addr120:
                           §§push(§§pop().buildableLandVO);
                        }
                     }
                     if(this._data.state == BlueprintVo.STATE_BUY_MORE_WITH_RC)
                     {
                        if(_loc1_ && Boolean(this))
                        {
                        }
                        addr243:
                        §§push(this.costComponent);
                        if(_loc2_ || _loc2_)
                        {
                           §§pop().invalidateProperties();
                           if(_loc2_)
                           {
                              addr277:
                              §§push(this.exclusiveGfx);
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§pop().dynaLibName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO((this._data as BlueprintVo).configObj);
                                 if(_loc1_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr330);
                              }
                              addr310:
                              §§push("MysteryReward_");
                              if(!_loc1_)
                              {
                                 §§push(§§pop() + (this._data as BlueprintVo).configObj.gfxId);
                              }
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc2_ || _loc2_)
                              {
                              }
                              §§goto(addr330);
                           }
                           else
                           {
                              addr264:
                              §§push(this.costComponent);
                           }
                           §§goto(addr328);
                        }
                        else
                        {
                           addr261:
                           §§pop().currentState = "hasCosts";
                           addr260:
                           if(!_loc1_)
                           {
                              §§goto(addr264);
                           }
                        }
                        §§goto(addr310);
                        §§push(this.exclusiveGfx);
                     }
                     else
                     {
                        §§push(this.costComponent);
                        if(!_loc1_)
                        {
                           §§goto(addr260);
                        }
                     }
                     §§pop().setData(this._veryData.costVOList);
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr277);
                     }
                  }
                  §§goto(addr328);
               }
               §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
               if(!_loc1_)
               {
                  §§push(§§pop() == §§pop());
                  if(!_loc1_)
                  {
                     if(!§§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                           §§pop();
                           if(_loc2_ || Boolean(this))
                           {
                              §§goto(addr214);
                           }
                           §§goto(addr228);
                        }
                     }
                  }
                  §§goto(addr220);
               }
               §§goto(addr219);
            }
            addr154:
            §§goto(addr173);
         }
         §§push(this.restrictionGroup);
         if(!_loc1_)
         {
            §§push(true);
            if(_loc2_)
            {
               §§pop().visible = §§pop();
               if(_loc2_)
               {
                  §§goto(addr154);
               }
               §§goto(addr217);
            }
            addr328:
            this.setTooltips();
            addr330:
            return;
         }
         §§goto(addr164);
         §§goto(addr165);
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._veryData = param1;
            if(_loc2_)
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowLeft"));
         if(!_loc3_)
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
            if(!_loc3_)
            {
               §§push("tooltipLeftScroll");
               if(_loc4_)
               {
                  addr54:
                  §§push(_loc1_);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     addr69:
                     if(!_loc3_)
                     {
                        §§push(this.center);
                     }
                     this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
                     if(_loc4_ || _loc2_)
                     {
                        this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(this._data);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(§§pop().permissionBuyable);
                              if(_loc4_ || _loc1_)
                              {
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 §§pop();
                                 if(_loc4_ || Boolean(this))
                                 {
                                 }
                              }
                              addr142:
                              if(!§§pop())
                              {
                              }
                           }
                           addr138:
                           §§push(§§pop().locked);
                           if(!_loc3_)
                           {
                              §§push(!§§pop());
                           }
                           §§goto(addr142);
                        }
                     }
                     §§goto(addr138);
                     §§push(this._data);
                  }
                  §§pop().setStyle(§§pop(),§§pop());
                  if(_loc4_ || _loc2_)
                  {
                     §§goto(addr69);
                  }
               }
               addr53:
               §§goto(addr54);
               §§push(_loc2_);
            }
            §§goto(addr53);
            §§push("tooltipRightScroll");
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.commitProperties();
            if(!(_loc1_ && _loc1_))
            {
               this.setupCenter();
               if(!(_loc1_ && _loc1_))
               {
                  this.setTooltips();
                  if(_loc1_ && _loc1_)
                  {
                  }
               }
            }
            this.updateAll();
         }
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(this._data);
            if(_loc5_)
            {
               §§push(§§pop().state);
               if(!_loc4_)
               {
                  addr369:
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(_loc5_ || Boolean(this))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(this.buildNowButton);
                           if(!_loc4_)
                           {
                              §§push(true);
                              if(_loc5_ || _loc1_)
                              {
                                 §§pop().enabled = §§pop();
                                 if(!_loc4_)
                                 {
                                    §§push(this.buildNowButton);
                                    if(!_loc4_)
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(!_loc4_)
                                       {
                                          §§pop().label = §§pop();
                                          if(!_loc4_)
                                          {
                                             §§push(this.buildNowButton);
                                             if(!(_loc4_ && _loc3_))
                                             {
                                                §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                                if(_loc5_)
                                                {
                                                   §§pop().toolTip = §§pop();
                                                   if(_loc5_)
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(_loc5_ || _loc1_)
                                                      {
                                                         §§push("button_icon_build");
                                                         if(!(_loc4_ && _loc1_))
                                                         {
                                                            §§pop().imageNameLeft = §§pop();
                                                            if(_loc5_)
                                                            {
                                                               §§push(this.buildNowButton);
                                                               if(_loc5_ || _loc2_)
                                                               {
                                                                  §§push("gui_popups_paperPopup");
                                                                  if(_loc5_ || _loc3_)
                                                                  {
                                                                     §§pop().libNameLeft = §§pop();
                                                                     addr363:
                                                                     if(_loc5_)
                                                                     {
                                                                        §§push(this.buildNowButton);
                                                                        if(_loc5_ || Boolean(this))
                                                                        {
                                                                           §§push(this.buildNowButton);
                                                                           if(!_loc4_)
                                                                           {
                                                                              §§push("");
                                                                              if(_loc5_ || _loc3_)
                                                                              {
                                                                                 addr271:
                                                                                 §§push(§§pop());
                                                                                 if(!(_loc4_ && _loc1_))
                                                                                 {
                                                                                    var _loc3_:* = §§pop();
                                                                                    if(!(_loc4_ && _loc2_))
                                                                                    {
                                                                                       §§pop().libNameRight = §§pop();
                                                                                       addr273:
                                                                                       if(!(_loc4_ && Boolean(this)))
                                                                                       {
                                                                                          §§push(_loc3_);
                                                                                          if(_loc5_)
                                                                                          {
                                                                                             if(_loc5_ || _loc3_)
                                                                                             {
                                                                                                §§pop().imageNameRight = §§pop();
                                                                                                if(_loc5_ || _loc1_)
                                                                                                {
                                                                                                   addr423:
                                                                                                   §§push(this.buildNowButton);
                                                                                                   if(_loc4_ && _loc3_)
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr415:
                                                                                          §§pop().toolTip = §§pop();
                                                                                          if(!(_loc4_ && _loc3_))
                                                                                          {
                                                                                             §§goto(addr423);
                                                                                          }
                                                                                          addr477:
                                                                                          §§push(this.buildNowButton);
                                                                                          if(_loc4_ && Boolean(this))
                                                                                          {
                                                                                          }
                                                                                          §§push(this._data.state);
                                                                                       }
                                                                                       if(!(_loc4_ && _loc2_))
                                                                                       {
                                                                                          §§pop().imageNameLeft = §§pop();
                                                                                          if(!_loc4_)
                                                                                          {
                                                                                             §§push(this._data);
                                                                                             if(!_loc4_)
                                                                                             {
                                                                                                §§push(§§pop().state);
                                                                                                if(_loc4_)
                                                                                                {
                                                                                                }
                                                                                                addr367:
                                                                                                §§push(BlueprintVo.STATE_PERMISSION_AVAILABLE);
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr415);
                                                                                    }
                                                                                    addr272:
                                                                                    §§goto(addr273);
                                                                                    §§push(_loc3_);
                                                                                 }
                                                                                 §§pop().libNameLeft = §§pop();
                                                                                 §§goto(addr272);
                                                                              }
                                                                              addr270:
                                                                              _loc3_ = §§pop();
                                                                              §§goto(addr271);
                                                                           }
                                                                           else
                                                                           {
                                                                              addr268:
                                                                              §§push("");
                                                                           }
                                                                           §§goto(addr270);
                                                                           §§push(§§pop());
                                                                        }
                                                                     }
                                                                     §§goto(addr423);
                                                                  }
                                                                  addr322:
                                                                  §§pop().imageNameRight = §§pop();
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            §§push(this.buildNowButton);
                                                            if(_loc5_)
                                                            {
                                                            }
                                                            addr404:
                                                            §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                                            if(_loc5_ || _loc2_)
                                                            {
                                                               §§goto(addr415);
                                                            }
                                                         }
                                                         addr377:
                                                         §§pop().imageNameRight = §§pop();
                                                         if(_loc5_)
                                                         {
                                                         }
                                                         §§goto(addr546);
                                                      }
                                                      addr486:
                                                      §§push(this._data);
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr545);
                                                      }
                                                      §§goto(addr415);
                                                   }
                                                   addr315:
                                                   §§push(this.buildNowButton);
                                                   if(!_loc4_)
                                                   {
                                                      §§push("dd_button_icon");
                                                      if(_loc5_)
                                                      {
                                                         §§goto(addr322);
                                                      }
                                                      §§goto(addr377);
                                                   }
                                                }
                                                addr360:
                                                §§pop().toolTip = §§pop();
                                                if(_loc5_)
                                                {
                                                   §§goto(addr363);
                                                }
                                                §§goto(addr377);
                                             }
                                             §§push(true);
                                             if(_loc5_ || _loc2_)
                                             {
                                                §§pop().showSparkle = §§pop();
                                                if(_loc4_)
                                                {
                                                }
                                                §§goto(addr363);
                                             }
                                             §§goto(addr545);
                                          }
                                          else
                                          {
                                             addr206:
                                             §§push(this.buildNowButton);
                                             if(_loc5_ || Boolean(_loc1_))
                                             {
                                                §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                                                if(!(_loc4_ && Boolean(this)))
                                                {
                                                   §§pop().label = §§pop();
                                                   if(_loc5_ || Boolean(this))
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(_loc5_)
                                                      {
                                                         §§push("gui_resources_icons");
                                                         if(_loc5_ || Boolean(this))
                                                         {
                                                            §§pop().libNameRight = §§pop();
                                                            if(_loc4_ && _loc2_)
                                                            {
                                                            }
                                                            §§goto(addr423);
                                                         }
                                                         §§goto(addr377);
                                                      }
                                                      §§goto(addr486);
                                                   }
                                                }
                                                §§goto(addr415);
                                             }
                                          }
                                          addr432:
                                          §§push(this.buildNowButton);
                                          if(_loc5_)
                                          {
                                             addr436:
                                             §§push(Boolean(§§pop().enabled));
                                             if(_loc5_ || _loc3_)
                                             {
                                                addr445:
                                                §§push(§§pop());
                                                if(!_loc4_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc4_)
                                                      {
                                                      }
                                                      §§goto(addr530);
                                                   }
                                                }
                                                §§goto(addr504);
                                             }
                                             §§pop().enabled = §§pop();
                                             if(!_loc4_)
                                             {
                                                §§goto(addr477);
                                             }
                                             §§goto(addr377);
                                          }
                                          addr517:
                                          §§push(Boolean(§§pop().enabled));
                                          if(_loc5_)
                                          {
                                             §§goto(addr521);
                                          }
                                          §§goto(addr545);
                                       }
                                       §§push(§§pop() == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§push(!§§pop());
                                       }
                                       addr545:
                                       §§push(§§pop().userCanAfford);
                                       if(!_loc4_)
                                       {
                                          §§push(!§§pop());
                                          if(_loc5_ || Boolean(_loc1_))
                                          {
                                             addr501:
                                             §§push(§§pop());
                                             if(!_loc4_)
                                             {
                                                addr504:
                                                if(§§pop())
                                                {
                                                   if(_loc5_ || _loc3_)
                                                   {
                                                      addr512:
                                                      §§pop();
                                                      if(_loc5_)
                                                      {
                                                      }
                                                      §§goto(addr415);
                                                   }
                                                }
                                             }
                                             addr522:
                                             if(§§pop())
                                             {
                                                if(!(_loc4_ && Boolean(this)))
                                                {
                                                   addr530:
                                                   §§pop();
                                                   §§goto(addr415);
                                                }
                                             }
                                          }
                                          addr521:
                                          §§goto(addr522);
                                          §§push(§§pop());
                                       }
                                       §§pop().showPlus = §§pop();
                                       addr546:
                                       var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                       var _loc2_:* = false;
                                       if(_loc5_)
                                       {
                                          §§push(this._data.permissionBuyable);
                                          if(!_loc4_)
                                          {
                                             if(§§pop())
                                             {
                                                addr584:
                                                if(_loc5_)
                                                {
                                                   §§push(true);
                                                }
                                                this.center.data = _loc1_;
                                             }
                                             addr578:
                                             _loc1_.blueprintVO = this._data;
                                             if(_loc5_)
                                             {
                                                §§goto(addr584);
                                             }
                                          }
                                          _loc2_ = §§pop();
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             §§goto(addr578);
                                          }
                                       }
                                       return;
                                    }
                                    addr349:
                                    §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§goto(addr360);
                                    }
                                    else
                                    {
                                       §§goto(addr415);
                                    }
                                 }
                                 §§push(this.buildNowButton);
                                 if(!_loc4_)
                                 {
                                    §§push(this.buildNowButton);
                                    if(_loc5_ || _loc2_)
                                    {
                                       §§goto(addr268);
                                    }
                                    §§goto(addr436);
                                 }
                                 §§goto(addr415);
                              }
                              §§pop();
                              if(_loc4_)
                              {
                              }
                              §§goto(addr415);
                           }
                           §§push(this._data);
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(§§pop().locked);
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§push(!§§pop());
                                 if(!_loc4_)
                                 {
                                    §§goto(addr436);
                                 }
                                 §§goto(addr512);
                              }
                              §§goto(addr521);
                           }
                           §§goto(addr415);
                        }
                        §§push(this.buildNowButton);
                        if(_loc5_ || _loc3_)
                        {
                           §§goto(addr349);
                        }
                        else
                        {
                           addr376:
                           §§goto(addr377);
                           §§push("layer_cc_icon");
                        }
                        §§goto(addr377);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(!_loc4_)
                        {
                           §§push(true);
                           if(!(_loc4_ && _loc3_))
                           {
                              §§pop().enabled = §§pop();
                              if(!_loc4_)
                              {
                                 §§goto(addr206);
                              }
                              §§goto(addr363);
                           }
                           §§goto(addr501);
                        }
                     }
                     addr515:
                     §§goto(addr517);
                     §§push(this.buildNowButton);
                  }
                  if(§§pop() == §§pop())
                  {
                     if(_loc5_)
                     {
                        §§push(this.buildNowButton);
                        if(!_loc4_)
                        {
                           §§goto(addr376);
                        }
                        §§goto(addr515);
                     }
                     addr395:
                     §§push(this.buildNowButton);
                     if(!(_loc4_ && _loc2_))
                     {
                        §§goto(addr404);
                     }
                     §§goto(addr432);
                  }
                  §§goto(addr423);
               }
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(!(_loc4_ && Boolean(this)))
               {
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc4_ && _loc3_))
                     {
                        §§goto(addr315);
                     }
                     §§goto(addr395);
                  }
                  else
                  {
                     §§push(this._data);
                  }
                  §§goto(addr423);
               }
               §§goto(addr369);
            }
            §§goto(addr367);
            §§push(§§pop().state);
         }
         §§push(this.buildNowButton);
         if(_loc5_)
         {
            §§push(false);
            if(!(_loc4_ && _loc2_))
            {
               §§pop().showSparkle = §§pop();
               if(!_loc4_)
               {
                  §§goto(addr395);
               }
               §§goto(addr415);
            }
            §§goto(addr445);
         }
         §§goto(addr432);
      }
      
      private function _ArchitectTemplate_MysteryBuilding_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 25;
               if(_loc3_ || Boolean(this))
               {
               }
               addr69:
               _loc1_.mxmlContent = [this._ArchitectTemplate_MysteryBuilding_LocaLabel1_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr86:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
            }
            §§goto(addr86);
         }
         _loc1_.top = -9;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr69);
         }
         §§goto(addr86);
      }
      
      private function _ArchitectTemplate_MysteryBuilding_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.maxWidth = 690;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.styleName = "flavorText";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "flavorText";
                     if(_loc3_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr79);
               }
               _loc1_.document = this;
               if(_loc3_)
               {
                  §§goto(addr79);
               }
            }
         }
         BindingManager.executeBindings(this,"flavorText",this.flavorText);
         addr79:
         this.flavorText = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 240;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 300;
               if(_loc2_)
               {
               }
               §§goto(addr86);
            }
            _loc1_.left = 4;
            if(_loc3_)
            {
               _loc1_.bottom = 10;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_MysteryBuilding_BuildingCostComponent1_i(),this._ArchitectTemplate_MysteryBuilding_StickyNoteComponent1_i()];
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr86);
         }
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.top = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.height = 115;
                  if(_loc2_)
                  {
                     _loc1_.id = "costComponent";
                     if(_loc3_)
                     {
                     }
                     addr88:
                     BindingManager.executeBindings(this,"costComponent",this.costComponent);
                     §§goto(addr94);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr94:
                  return _loc1_;
               }
            }
            addr83:
            this.costComponent = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr83);
         }
         §§goto(addr88);
      }
      
      private function _ArchitectTemplate_MysteryBuilding_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.bottom = 28;
               if(_loc3_)
               {
                  _loc1_.height = 126;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.tapeLeft = true;
                     if(_loc2_)
                     {
                     }
                  }
                  addr112:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr117:
                     this.restrictionGroup = _loc1_;
                     if(_loc3_)
                     {
                        BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
                     }
                  }
                  §§goto(addr128);
               }
               §§goto(addr72);
            }
            _loc1_.tapeRight = true;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.visible = false;
               if(!_loc2_)
               {
                  addr72:
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_MysteryBuilding_Array4_c);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr128:
                  return _loc1_;
               }
               §§goto(addr112);
            }
         }
         _loc1_.id = "restrictionGroup";
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr112);
               }
            }
         }
         §§goto(addr117);
      }
      
      private function _ArchitectTemplate_MysteryBuilding_Array4_c() : Array
      {
         return [this._ArchitectTemplate_MysteryBuilding_DynamicImageButton1_i(),this._ArchitectTemplate_MysteryBuilding_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_MysteryBuilding_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_ || _loc3_)
            {
               _loc1_.right = 8;
               if(_loc3_)
               {
                  _loc1_.top = -10;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
                     if(!_loc2_)
                     {
                        _loc1_.id = "restrictionFeatureButton";
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr91:
               this.restrictionFeatureButton = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr102);
            }
            BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
            §§goto(addr102);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
               addr102:
               return _loc1_;
            }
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
      
      private function _ArchitectTemplate_MysteryBuilding_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = 9;
               if(_loc2_)
               {
               }
               §§goto(addr70);
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_MysteryBuilding_PostitHeaderComponent1_i(),this._ArchitectTemplate_MysteryBuilding_HGroup2_c()];
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr70);
            }
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc2_)
         {
            _loc1_.id = "restrictionHeader";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.restrictionHeader = _loc1_;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr69);
            }
         }
         BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
         addr69:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalAlign = "left";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr86);
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_MysteryBuilding_BriskImageDynaLib1_i(),this._ArchitectTemplate_MysteryBuilding_LocaLabel2_i()];
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr86);
         }
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
         }
         _loc1_.id = "restrictionGfx";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr73);
            }
         }
         this.restrictionGfx = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr73);
         }
         addr73:
         BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!_loc2_)
            {
               _loc1_.id = "restrictionName";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.restrictionName = _loc1_;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
         addr80:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_VGroup2_c() : VGroup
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
               if(!_loc2_)
               {
                  _loc1_.height = 300;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr106);
               }
               §§goto(addr103);
            }
            §§goto(addr84);
         }
         _loc1_.bottom = 15;
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "top";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.gap = 15;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr93);
               }
               addr84:
               _loc1_.mxmlContent = [this._ArchitectTemplate_MysteryBuilding_DetailsCenterComponent1_i(),this._ArchitectTemplate_MysteryBuilding_MultistateButton1_i()];
               if(!_loc2_)
               {
                  addr93:
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        addr103:
                        _loc1_.document = this;
                        §§goto(addr106);
                     }
                  }
               }
               §§goto(addr106);
            }
            §§goto(addr103);
         }
         addr106:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "center";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr73:
               BindingManager.executeBindings(this,"center",this.center);
            }
            §§goto(addr79);
         }
         this.center = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr73);
         }
         addr79:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 204;
            if(_loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(_loc3_ && _loc3_)
               {
               }
            }
            _loc1_.libNameLeft = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.id = "buildNowButton";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  addr78:
                  this.buildNowButton = _loc1_;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 240;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.height = 300;
               if(_loc3_)
               {
               }
               addr61:
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_MysteryBuilding_StickyNoteComponent2_c()];
                  if(_loc3_)
                  {
                  }
                  addr90:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr90);
                  }
               }
            }
            _loc1_.right = -10;
            if(!_loc3_)
            {
               _loc1_.bottom = 25;
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr61);
               }
               §§goto(addr90);
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr63:
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_MysteryBuilding_Array9_c);
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr81:
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr84);
         }
         _loc1_.height = 250;
         if(!_loc3_)
         {
            _loc1_.tapeTop = true;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.tapeBottom = true;
               if(_loc2_)
               {
               }
               addr84:
               return _loc1_;
            }
            §§goto(addr81);
         }
         §§goto(addr63);
      }
      
      private function _ArchitectTemplate_MysteryBuilding_Array9_c() : Array
      {
         return [this._ArchitectTemplate_MysteryBuilding_VGroup4_c()];
      }
      
      private function _ArchitectTemplate_MysteryBuilding_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._ArchitectTemplate_MysteryBuilding_PostitHeaderComponent2_i(),this._ArchitectTemplate_MysteryBuilding_BriskImageDynaLib2_i()];
               if(_loc2_)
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
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.id = "exclusiveHeader";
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
                  }
               }
               §§goto(addr64);
            }
            this.exclusiveHeader = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr64);
         }
         BindingManager.executeBindings(this,"exclusiveHeader",this.exclusiveHeader);
         addr64:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_MysteryBuilding_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.id = "exclusiveGfx";
            if(_loc2_)
            {
            }
            §§goto(addr53);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         addr53:
         this.exclusiveGfx = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            addr63:
            BindingManager.executeBindings(this,"exclusiveGfx",this.exclusiveGfx);
         }
         return _loc1_;
      }
      
      public function ___ArchitectTemplate_MysteryBuilding_Group1_creationComplete(param1:FlexEvent) : void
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._597326554buildNowButton = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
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
               if(!(_loc3_ && _loc3_))
               {
                  this._1364013995center = param1;
                  if(_loc4_)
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1253508016costComponent;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1253508016costComponent = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get exclusiveGfx() : BriskImageDynaLib
      {
         return this._792695813exclusiveGfx;
      }
      
      public function set exclusiveGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._792695813exclusiveGfx;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._792695813exclusiveGfx = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"exclusiveGfx",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get exclusiveHeader() : PostitHeaderComponent
      {
         return this._1443651893exclusiveHeader;
      }
      
      public function set exclusiveHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1443651893exclusiveHeader;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1443651893exclusiveHeader = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"exclusiveHeader",_loc2_,param1));
         addr78:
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
            }
         }
         addr77:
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
            §§goto(addr62);
         }
         this._188635812restrictionFeatureButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionFeatureButton",_loc2_,param1));
         addr62:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._294445069restrictionGfx = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._505777645restrictionGroup;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._505777645restrictionGroup = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1516951929restrictionHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1516951929restrictionHeader = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._538066039restrictionName = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
      }
   }
}

