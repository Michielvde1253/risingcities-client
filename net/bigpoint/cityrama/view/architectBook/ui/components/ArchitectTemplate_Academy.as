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
   
   public class ArchitectTemplate_Academy extends Group
   {
      public static const NAME:String = "ArchitectTemplate_Academy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && ArchitectTemplate_Academy))
      {
         NAME = "ArchitectTemplate_Academy";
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
      
      public function ArchitectTemplate_Academy()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               addr71:
               this.addEventListener("creationComplete",this.___ArchitectTemplate_Academy_Group1_creationComplete);
            }
            §§goto(addr76);
         }
         this.percentWidth = 100;
         if(_loc2_ || _loc1_)
         {
            this.percentHeight = 100;
            if(!_loc1_)
            {
               this.mxmlContent = [this._ArchitectTemplate_Academy_HGroup1_c(),this._ArchitectTemplate_Academy_Group2_c(),this._ArchitectTemplate_Academy_VGroup2_c(),this._ArchitectTemplate_Academy_Group3_c()];
               if(_loc2_)
               {
               }
            }
            addr76:
            return;
         }
         §§goto(addr71);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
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
         if(_loc3_)
         {
            this.effectsHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            if(_loc3_)
            {
               §§push(this.buildNowButton);
               if(_loc3_)
               {
                  §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
                  if(_loc4_)
                  {
                  }
                  addr51:
                  §§push(this.buildNowButton);
               }
               §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
               if(_loc3_ || _loc2_)
               {
                  this.restrictionFeatureButton.visible = this.restrictionFeatureButton.includeInLayout = false;
                  if(_loc3_)
                  {
                     this.setupCenter();
                     if(_loc4_)
                     {
                     }
                  }
               }
               §§goto(addr91);
            }
            this.updateAll();
            §§goto(addr91);
         }
         this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
         if(!_loc4_)
         {
            §§goto(addr51);
         }
         addr91:
      }
      
      override public function get name() : String
      {
         return NAME;
      }
      
      private function handleEffectFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            dispatchEvent(new Event("effectFeatureClick"));
         }
      }
      
      private function handleBuildClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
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
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._data = param1.bluePrintVO;
            if(_loc3_ || Boolean(param1))
            {
               this._veryData = param1;
               if(_loc3_ || _loc2_)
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.flavorText.text = this._veryData.descriptionVo.descriptionText;
            if(!(_loc2_ && _loc1_))
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(_loc1_)
               {
                  if(§§pop() != "")
                  {
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(this.restrictionGfx);
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(this._veryData);
                           if(_loc1_ || Boolean(this))
                           {
                              addr102:
                              §§push(§§pop().buildableLandVO);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(§§pop().visualLibName);
                                 if(!_loc2_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(_loc1_ || _loc2_)
                                    {
                                    }
                                    §§goto(addr336);
                                 }
                                 addr119:
                                 §§pop().toolTip = §§pop();
                                 if(!_loc2_)
                                 {
                                    §§goto(addr122);
                                 }
                                 §§goto(addr206);
                                 §§push(this.costComponent);
                              }
                              §§push(§§pop().visualName);
                              if(_loc1_)
                              {
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc1_ || _loc1_)
                                 {
                                    addr118:
                                    §§push(this.restrictionGfx);
                                    §§push(this._veryData.buildableLandVO.toolTip);
                                 }
                                 §§goto(addr122);
                              }
                              §§goto(addr119);
                           }
                           addr99:
                           §§push(§§pop().buildableLandVO);
                           if(!_loc2_)
                           {
                              §§goto(addr102);
                           }
                           §§goto(addr118);
                        }
                        addr95:
                        §§push(this._veryData);
                        if(_loc1_)
                        {
                           §§goto(addr99);
                        }
                        §§goto(addr118);
                     }
                     §§goto(addr266);
                     §§push(this.constructionStepsComponent);
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr155);
                  §§push(false);
               }
               §§goto(addr203);
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
            }
            §§push(this.constructionStepsComponent);
            if(_loc1_)
            {
               §§push("noSteps");
               if(_loc1_ || Boolean(this))
               {
                  §§pop().currentState = §§pop();
                  if(!(_loc2_ && _loc2_))
                  {
                     addr122:
                     this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(this.restrictionGroup);
                        if(_loc1_)
                        {
                           §§push(true);
                           if(_loc1_ || Boolean(this))
                           {
                              §§pop().visible = §§pop();
                              §§goto(addr323);
                           }
                           addr196:
                           §§push(this._data);
                           if(_loc1_)
                           {
                              §§goto(addr200);
                           }
                           §§goto(addr263);
                        }
                        addr155:
                        §§pop().visible = §§pop();
                        if(!_loc2_)
                        {
                           §§goto(addr158);
                        }
                        §§goto(addr196);
                     }
                     addr323:
                     if(!_loc2_)
                     {
                        addr158:
                        §§push(this._data);
                        if(!_loc2_)
                        {
                           §§push(§§pop().state);
                           if(!_loc2_)
                           {
                              §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                              if(!_loc2_)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(!_loc2_)
                                 {
                                    if(!§§pop())
                                    {
                                       §§goto(addr266);
                                    }
                                 }
                                 addr206:
                                 if(§§pop())
                                 {
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§push(this.costComponent);
                                       if(_loc1_)
                                       {
                                          §§push("noCosts");
                                          if(!_loc2_)
                                          {
                                             §§pop().currentState = §§pop();
                                             if(_loc1_ || Boolean(this))
                                             {
                                                §§push(this.costComponent);
                                                if(_loc1_ || Boolean(this))
                                                {
                                                   §§pop().invalidateProperties();
                                                   if(_loc1_)
                                                   {
                                                      §§goto(addr263);
                                                   }
                                                }
                                                else
                                                {
                                                   addr251:
                                                   §§push("hasCosts");
                                                }
                                             }
                                          }
                                          §§pop().currentState = §§pop();
                                          if(_loc2_)
                                          {
                                          }
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(this.costComponent);
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§goto(addr251);
                                    }
                                 }
                                 §§pop().setData(this._veryData.costVOList);
                                 if(!_loc2_)
                                 {
                                    §§goto(addr263);
                                 }
                              }
                              addr203:
                              §§push(§§pop() == §§pop());
                              if(!_loc2_)
                              {
                                 §§goto(addr206);
                              }
                              addr266:
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§pop();
                                 if(_loc1_ || _loc1_)
                                 {
                                 }
                                 addr263:
                                 §§push(this._data.hasConstructionSteps);
                              }
                              if(!§§pop())
                              {
                                 if(_loc1_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§push(this.constructionStepsComponent);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    addr300:
                                    §§pop().currentState = "hasSteps";
                                    addr299:
                                    if(_loc2_ && _loc2_)
                                    {
                                    }
                                    §§goto(addr336);
                                 }
                              }
                              §§pop().setData(this._veryData.materialVOList);
                              if(_loc2_)
                              {
                              }
                              §§goto(addr336);
                           }
                        }
                        addr200:
                        §§push(§§pop().state);
                     }
                     this.effectsList.dataProvider = this._veryData.consequenceVOList;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr336);
               }
               addr336:
               this.setTooltips();
               return;
            }
            §§goto(addr299);
            §§goto(addr300);
         }
         §§push(this.restrictionGfx);
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr95);
         }
         §§goto(addr118);
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowLeft"));
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight"));
         if(_loc3_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(this.center);
            if(_loc3_ || _loc3_)
            {
               §§push("tooltipLeftScroll");
               if(_loc3_ || _loc2_)
               {
                  §§push(_loc1_);
                  if(_loc3_ || Boolean(this))
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     addr145:
                     addr134:
                     addr136:
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(this.center);
                     }
                     §§push(this._data.locked);
                     if(_loc3_ || _loc2_)
                     {
                        addr144:
                        §§push(!§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc3_ || _loc1_)
                        {
                        }
                     }
                     this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
                     if(_loc3_)
                     {
                        addr169:
                        this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
                     }
                  }
                  addr73:
                  §§pop().setStyle(§§pop(),§§pop());
                  if(!_loc4_)
                  {
                     this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
                     if(!_loc4_)
                     {
                        §§push(this._data);
                        if(!(_loc4_ && _loc1_))
                        {
                           §§push(§§pop().permissionBuyable);
                           if(!(_loc4_ && _loc3_))
                           {
                              §§push(§§pop());
                              if(_loc3_ || _loc2_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc3_ || _loc2_)
                                    {
                                    }
                                 }
                                 §§goto(addr145);
                              }
                              §§pop();
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr134);
                              }
                           }
                           §§goto(addr144);
                        }
                        §§goto(addr136);
                     }
                     §§goto(addr145);
                  }
                  §§goto(addr169);
               }
               addr72:
               §§goto(addr73);
               §§push(_loc2_);
            }
            §§goto(addr72);
            §§push("tooltipRightScroll");
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(_loc1_ || _loc2_)
            {
               this.setupCenter();
               if(!_loc2_)
               {
                  this.setTooltips();
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
               this.updateAll();
            }
         }
      }
      
      private function setupCenter() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && _loc2_))
         {
            §§push(this._data);
            if(_loc5_)
            {
               §§push(§§pop().state);
               if(!_loc4_)
               {
                  addr339:
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(!(_loc4_ && _loc2_))
                  {
                     if(§§pop() == §§pop())
                     {
                        addr195:
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(this.buildNowButton);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(true);
                              if(!_loc4_)
                              {
                                 §§pop().enabled = §§pop();
                                 if(_loc5_)
                                 {
                                    §§push(this.buildNowButton);
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                                       if(_loc5_)
                                       {
                                          §§pop().label = §§pop();
                                          if(_loc5_)
                                          {
                                             §§push(this.buildNowButton);
                                             if(_loc5_)
                                             {
                                                §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                                if(_loc5_)
                                                {
                                                   §§pop().toolTip = §§pop();
                                                   if(!_loc4_)
                                                   {
                                                      §§push(this.buildNowButton);
                                                      if(_loc5_)
                                                      {
                                                         §§push("button_icon_build");
                                                         if(!_loc4_)
                                                         {
                                                            §§pop().imageNameLeft = §§pop();
                                                            if(!_loc4_)
                                                            {
                                                               §§push(this.buildNowButton);
                                                               if(_loc5_)
                                                               {
                                                                  §§push("gui_popups_paperPopup");
                                                                  if(_loc5_)
                                                                  {
                                                                     §§pop().libNameLeft = §§pop();
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§push(this.buildNowButton);
                                                                        if(_loc5_)
                                                                        {
                                                                           §§push(this.buildNowButton);
                                                                           if(_loc5_ || _loc2_)
                                                                           {
                                                                              §§push("");
                                                                              if(_loc5_)
                                                                              {
                                                                                 addr236:
                                                                                 §§push(§§pop());
                                                                                 if(_loc5_ || _loc1_)
                                                                                 {
                                                                                    var _loc3_:* = §§pop();
                                                                                    if(!_loc4_)
                                                                                    {
                                                                                       §§pop().libNameRight = §§pop();
                                                                                       if(!(_loc4_ && _loc2_))
                                                                                       {
                                                                                          §§push(_loc3_);
                                                                                          if(!_loc4_)
                                                                                          {
                                                                                             if(_loc4_)
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                          addr390:
                                                                                          §§pop().toolTip = §§pop();
                                                                                          if(_loc5_ || _loc3_)
                                                                                          {
                                                                                          }
                                                                                          addr536:
                                                                                          var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                                                                          var _loc2_:* = false;
                                                                                          if(!_loc4_)
                                                                                          {
                                                                                             §§push(this._data);
                                                                                             if(_loc5_ || _loc3_)
                                                                                             {
                                                                                                §§push(§§pop().permissionBuyable);
                                                                                                if(!_loc4_)
                                                                                                {
                                                                                                   if(§§pop())
                                                                                                   {
                                                                                                      §§goto(addr602);
                                                                                                   }
                                                                                                   §§goto(addr587);
                                                                                                }
                                                                                                §§goto(addr584);
                                                                                             }
                                                                                             if(§§pop().permission.permissionsBought < this._data.permission.config.buyCap)
                                                                                             {
                                                                                                if(!_loc4_)
                                                                                                {
                                                                                                   addr584:
                                                                                                   _loc2_ = §§pop();
                                                                                                   if(!_loc4_)
                                                                                                   {
                                                                                                      addr587:
                                                                                                      _loc1_.blueprintVO = this._data;
                                                                                                      if(_loc4_ && _loc3_)
                                                                                                      {
                                                                                                      }
                                                                                                      §§goto(addr602);
                                                                                                   }
                                                                                                   addr602:
                                                                                                   if(_loc5_ || _loc3_)
                                                                                                   {
                                                                                                      §§push(this._data);
                                                                                                   }
                                                                                                   return;
                                                                                                   §§push(true);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr587);
                                                                                          }
                                                                                          this.center.data = _loc1_;
                                                                                          §§goto(addr602);
                                                                                       }
                                                                                       addr238:
                                                                                       if(!_loc4_)
                                                                                       {
                                                                                          §§pop().imageNameLeft = §§pop();
                                                                                          if(_loc5_ || Boolean(this))
                                                                                          {
                                                                                             §§push(this._data);
                                                                                             if(!(_loc4_ && _loc2_))
                                                                                             {
                                                                                                §§push(§§pop().state);
                                                                                                if(_loc5_)
                                                                                                {
                                                                                                   §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
                                                                                                   if(!(_loc4_ && Boolean(_loc1_)))
                                                                                                   {
                                                                                                      if(§§pop() == §§pop())
                                                                                                      {
                                                                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                                                                         {
                                                                                                            §§push(this.buildNowButton);
                                                                                                            if(!_loc4_)
                                                                                                            {
                                                                                                               §§push("dd_button_icon");
                                                                                                               if(_loc5_)
                                                                                                               {
                                                                                                                  §§pop().imageNameRight = §§pop();
                                                                                                                  if(_loc4_)
                                                                                                                  {
                                                                                                                  }
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                         addr457:
                                                                                                         §§push(this.buildNowButton);
                                                                                                         if(_loc4_)
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         §§push(this._data);
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          §§push(this.buildNowButton);
                                                                                          if(_loc5_)
                                                                                          {
                                                                                             §§push(true);
                                                                                             if(_loc5_ || _loc2_)
                                                                                             {
                                                                                                §§pop().showSparkle = §§pop();
                                                                                                if(!_loc4_)
                                                                                                {
                                                                                                   §§push(this.buildNowButton);
                                                                                                   if(_loc4_ && _loc2_)
                                                                                                   {
                                                                                                   }
                                                                                                   addr402:
                                                                                                   §§push(this.buildNowButton);
                                                                                                   if(_loc4_ && _loc3_)
                                                                                                   {
                                                                                                   }
                                                                                                   addr502:
                                                                                                   §§push(Boolean(§§pop().enabled));
                                                                                                   if(!(_loc4_ && _loc3_))
                                                                                                   {
                                                                                                      addr511:
                                                                                                      addr512:
                                                                                                      if(§§pop())
                                                                                                      {
                                                                                                         if(_loc4_ && _loc3_)
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                      addr535:
                                                                                                      §§pop().showPlus = §§pop();
                                                                                                      §§goto(addr536);
                                                                                                   }
                                                                                                   addr520:
                                                                                                   §§pop();
                                                                                                }
                                                                                                §§goto(addr457);
                                                                                             }
                                                                                             addr420:
                                                                                             §§push(§§pop());
                                                                                             if(!(_loc4_ && _loc2_))
                                                                                             {
                                                                                                if(§§pop())
                                                                                                {
                                                                                                   if(!(_loc4_ && Boolean(this)))
                                                                                                   {
                                                                                                      §§pop();
                                                                                                      if(!_loc4_)
                                                                                                      {
                                                                                                         addr439:
                                                                                                         §§push(this._data);
                                                                                                         if(_loc5_)
                                                                                                         {
                                                                                                            §§push(§§pop().locked);
                                                                                                            if(_loc5_)
                                                                                                            {
                                                                                                               §§push(!§§pop());
                                                                                                               if(_loc5_ || _loc2_)
                                                                                                               {
                                                                                                               }
                                                                                                               §§goto(addr520);
                                                                                                            }
                                                                                                         }
                                                                                                         addr523:
                                                                                                         §§push(§§pop().state == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                                                                         if(_loc5_ || _loc3_)
                                                                                                         {
                                                                                                         }
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr535);
                                                                                                }
                                                                                                §§pop().enabled = §§pop();
                                                                                                if(!_loc4_)
                                                                                                {
                                                                                                   §§goto(addr457);
                                                                                                }
                                                                                                §§goto(addr536);
                                                                                             }
                                                                                             if(§§pop())
                                                                                             {
                                                                                                if(!_loc4_)
                                                                                                {
                                                                                                   addr492:
                                                                                                   §§pop();
                                                                                                   if(_loc5_ || Boolean(this))
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr535);
                                                                                             }
                                                                                             §§goto(addr511);
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr390);
                                                                                    }
                                                                                    addr237:
                                                                                    §§goto(addr238);
                                                                                    §§push(_loc3_);
                                                                                 }
                                                                                 §§pop().libNameLeft = §§pop();
                                                                                 §§goto(addr237);
                                                                              }
                                                                              addr235:
                                                                              _loc3_ = §§pop();
                                                                              §§goto(addr236);
                                                                           }
                                                                           else
                                                                           {
                                                                              addr233:
                                                                              §§push("");
                                                                           }
                                                                           §§goto(addr235);
                                                                           §§push(§§pop());
                                                                        }
                                                                        else
                                                                        {
                                                                           addr229:
                                                                           §§push(this.buildNowButton);
                                                                           if(!_loc4_)
                                                                           {
                                                                              §§goto(addr233);
                                                                           }
                                                                        }
                                                                        §§push(Boolean(§§pop().enabled));
                                                                        if(!(_loc4_ && _loc2_))
                                                                        {
                                                                           §§goto(addr420);
                                                                        }
                                                                        addr486:
                                                                        §§push(§§pop());
                                                                        if(!_loc4_)
                                                                        {
                                                                           §§goto(addr420);
                                                                        }
                                                                        §§goto(addr512);
                                                                     }
                                                                     addr461:
                                                                     §§push(this._data);
                                                                     if(_loc5_ || _loc3_)
                                                                     {
                                                                        §§push(§§pop().userCanAfford);
                                                                        if(!(_loc4_ && _loc3_))
                                                                        {
                                                                           §§push(!§§pop());
                                                                           if(_loc4_ && _loc2_)
                                                                           {
                                                                           }
                                                                           §§goto(addr492);
                                                                        }
                                                                        §§goto(addr486);
                                                                     }
                                                                     §§goto(addr523);
                                                                  }
                                                               }
                                                               §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                                               if(_loc4_ && _loc3_)
                                                               {
                                                               }
                                                               §§goto(addr390);
                                                            }
                                                         }
                                                         addr357:
                                                         §§pop().imageNameRight = §§pop();
                                                         if(!(_loc4_ && Boolean(this)))
                                                         {
                                                            addr365:
                                                            §§push(this.buildNowButton);
                                                            if(_loc5_)
                                                            {
                                                            }
                                                            §§goto(addr439);
                                                         }
                                                      }
                                                      addr356:
                                                      §§goto(addr357);
                                                      §§push("layer_cc_icon");
                                                   }
                                                }
                                                §§pop().imageNameRight = §§pop();
                                                if(_loc4_)
                                                {
                                                }
                                             }
                                          }
                                          addr333:
                                       }
                                       §§pop().toolTip = §§pop();
                                       if(!_loc4_)
                                       {
                                          §§goto(addr333);
                                       }
                                       else
                                       {
                                          §§goto(addr365);
                                       }
                                    }
                                    §§push(false);
                                    if(_loc5_ || _loc3_)
                                    {
                                       addr377:
                                       §§pop().showSparkle = §§pop();
                                       if(!_loc4_)
                                       {
                                          §§push(this.buildNowButton);
                                          if(!_loc4_)
                                          {
                                             §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                             if(!_loc4_)
                                             {
                                                §§goto(addr390);
                                             }
                                             §§goto(addr439);
                                          }
                                          §§goto(addr461);
                                       }
                                       §§goto(addr457);
                                    }
                                    §§goto(addr520);
                                 }
                                 addr220:
                                 §§push(this.buildNowButton);
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§goto(addr229);
                                 }
                              }
                              §§goto(addr511);
                              §§push(!§§pop());
                           }
                           §§goto(addr439);
                           §§push(this._data);
                        }
                        §§push(this.buildNowButton);
                        if(_loc5_ || Boolean(this))
                        {
                           §§push("gui_resources_icons");
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              §§pop().libNameRight = §§pop();
                              if(_loc5_ || Boolean(this))
                              {
                                 §§goto(addr220);
                              }
                              §§goto(addr390);
                           }
                           §§goto(addr357);
                        }
                        §§goto(addr461);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(_loc5_)
                        {
                           §§push(true);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§pop().enabled = §§pop();
                              if(_loc5_ || Boolean(_loc1_))
                              {
                                 §§push(this.buildNowButton);
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                                    if(_loc5_)
                                    {
                                       §§pop().label = §§pop();
                                       if(_loc5_)
                                       {
                                          §§goto(addr195);
                                       }
                                       §§goto(addr220);
                                    }
                                    §§goto(addr390);
                                 }
                                 §§goto(addr461);
                              }
                              §§goto(addr390);
                           }
                           §§goto(addr377);
                        }
                     }
                     addr500:
                     §§goto(addr502);
                     §§push(this.buildNowButton);
                  }
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(this.buildNowButton);
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           §§goto(addr356);
                        }
                        §§goto(addr500);
                     }
                     §§goto(addr457);
                  }
               }
               addr337:
               §§goto(addr339);
               §§push(BlueprintVo.STATE_PERMISSION_AVAILABLE);
            }
            §§goto(addr337);
            §§push(§§pop().state);
         }
         §§push(this.buildNowButton);
         if(_loc5_)
         {
            §§goto(addr402);
         }
         §§goto(addr439);
      }
      
      private function _ArchitectTemplate_Academy_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.height = 25;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr85);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = -9;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr85);
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_Academy_LocaLabel1_i()];
            if(_loc2_ || _loc2_)
            {
               §§goto(addr85);
            }
         }
         _loc1_.document = this;
         addr85:
         if(!_loc1_.document)
         {
            if(_loc3_ && _loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxWidth = 690;
            if(_loc3_)
            {
            }
            addr64:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            this.flavorText = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.maxDisplayedLines = 2;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "flavorText";
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.id = "flavorText";
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr64);
         }
         addr79:
         BindingManager.executeBindings(this,"flavorText",this.flavorText);
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 240;
            if(_loc3_)
            {
               _loc1_.height = 300;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.left = 4;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.bottom = 10;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Academy_StickyNoteComponent1_i(),this._ArchitectTemplate_Academy_BuildingCostComponent1_i(),this._ArchitectTemplate_Academy_BuildingConstructionStepsComponent1_i()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr83);
            }
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 226;
            if(_loc3_ || _loc2_)
            {
               _loc1_.top = 88;
               if(_loc2_)
               {
               }
               addr102:
               this.restrictionGroup = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr113);
            }
            §§goto(addr107);
         }
         _loc1_.height = 120;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.left = 8;
            if(!_loc2_)
            {
               _loc1_.visible = false;
               if(!_loc2_)
               {
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Academy_Array4_c);
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr107:
                  BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
                  §§goto(addr113);
               }
               addr113:
               return _loc1_;
            }
            addr97:
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr102);
         }
         _loc1_.id = "restrictionGroup";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr97);
               }
               §§goto(addr107);
            }
         }
         §§goto(addr102);
      }
      
      private function _ArchitectTemplate_Academy_Array4_c() : Array
      {
         return [this._ArchitectTemplate_Academy_DynamicImageButton1_i(),this._ArchitectTemplate_Academy_VGroup1_c()];
      }
      
      private function _ArchitectTemplate_Academy_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "featureInfoButton";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.right = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.top = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
                     if(_loc3_)
                     {
                     }
                  }
                  addr90:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr95:
                     this.restrictionFeatureButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr106);
            }
            _loc1_.id = "restrictionFeatureButton";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr90);
                  }
               }
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
         addr106:
         return _loc1_;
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
      
      private function _ArchitectTemplate_Academy_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.top = 9;
               if(_loc2_ && _loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_Academy_PostitHeaderComponent1_i(),this._ArchitectTemplate_Academy_HGroup2_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr78);
            }
         }
         addr78:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_PostitHeaderComponent1_i() : PostitHeaderComponent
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
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr58:
                  BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
               }
               this.restrictionHeader = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr58);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "left";
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Academy_BriskImageDynaLib1_i(),this._ArchitectTemplate_Academy_LocaLabel2_i()];
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
            §§goto(addr79);
         }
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
               §§goto(addr84);
            }
            addr79:
            this.restrictionGfx = _loc1_;
            if(!_loc2_)
            {
               addr84:
               BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
            }
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc3_)
            {
               _loc1_.id = "restrictionName";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr59);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr59);
         }
         BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
         addr59:
         this.restrictionName = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.top = 0;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr66);
            }
            _loc1_.height = 115;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "costComponent";
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr66);
               }
               §§goto(addr78);
            }
            §§goto(addr66);
         }
         BindingManager.executeBindings(this,"costComponent",this.costComponent);
         addr66:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr78:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
         }
         this.costComponent = _loc1_;
         if(_loc2_ || _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_BuildingConstructionStepsComponent1_i() : BuildingConstructionStepsComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingConstructionStepsComponent = new BuildingConstructionStepsComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.height = 130;
               if(!_loc3_)
               {
                  _loc1_.bottom = -10;
                  if(_loc2_)
                  {
                  }
                  addr51:
                  _loc1_.document = this;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr68:
                     this.constructionStepsComponent = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr84);
                  }
               }
            }
            BindingManager.executeBindings(this,"constructionStepsComponent",this.constructionStepsComponent);
            §§goto(addr84);
         }
         _loc1_.id = "constructionStepsComponent";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               addr84:
               return _loc1_;
            }
            §§goto(addr68);
         }
         §§goto(addr51);
      }
      
      private function _ArchitectTemplate_Academy_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.left = 240;
            if(_loc2_ || _loc3_)
            {
               _loc1_.right = 220;
               if(_loc3_)
               {
               }
               addr66:
               _loc1_.verticalAlign = "top";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr81);
            }
            addr76:
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               addr81:
               _loc1_.gap = 15;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Academy_DetailsCenterComponent1_i(),this._ArchitectTemplate_Academy_MultistateButton1_i()];
                  addr91:
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
               return _loc1_;
            }
            §§goto(addr91);
         }
         _loc1_.height = 300;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.bottom = 15;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr66);
            }
            §§goto(addr76);
         }
         §§goto(addr91);
      }
      
      private function _ArchitectTemplate_Academy_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(!_loc2_)
         {
            _loc1_.id = "center";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.center = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr75);
         }
         BindingManager.executeBindings(this,"center",this.center);
         addr75:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.width = 204;
            if(_loc2_ || _loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "buildNowButton";
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr83);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               addr83:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr88:
                  this.buildNowButton = _loc1_;
                  if(_loc2_)
                  {
                     BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
                  }
               }
               addr99:
               return _loc1_;
            }
         }
         §§goto(addr88);
      }
      
      private function _ArchitectTemplate_Academy_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 220;
            if(_loc2_)
            {
               _loc1_.height = 300;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.right = -4;
                  if(_loc2_)
                  {
                  }
                  addr70:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        addr80:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.bottom = 10;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._ArchitectTemplate_Academy_StickyNoteComponent2_c()];
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr70);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 150;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.bottom = 120;
                  if(!_loc2_)
                  {
                     _loc1_.tapeTop = true;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr105);
                  }
                  §§goto(addr92);
               }
            }
            _loc1_.right = 15;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr92);
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Academy_Array9_c);
         if(_loc3_ || _loc2_)
         {
            addr92:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  addr102:
                  _loc1_.document = this;
               }
            }
            addr105:
            return _loc1_;
         }
         §§goto(addr102);
      }
      
      private function _ArchitectTemplate_Academy_Array9_c() : Array
      {
         return [this._ArchitectTemplate_Academy_VGroup3_i(),this._ArchitectTemplate_Academy_DynamicImageButton2_i()];
      }
      
      private function _ArchitectTemplate_Academy_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.paddingTop = 5;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Academy_PostitHeaderComponent2_i(),this._ArchitectTemplate_Academy_HGroup3_c()];
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr94);
            }
            _loc1_.id = "effectsGroup";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               addr83:
               this.effectsGroup = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr94);
            }
            BindingManager.executeBindings(this,"effectsGroup",this.effectsGroup);
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr83);
         }
         addr94:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc2_ || _loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.id = "effectsHeader";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  this.effectsHeader = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"effectsHeader",this.effectsHeader);
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.paddingTop = 10;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               _loc1_.mxmlContent = [this._ArchitectTemplate_Academy_List1_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr79:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_)
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Academy_ClassFactory1_c();
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.setStyle("skinClass",ArchitectImageValueSkin);
               if(_loc3_)
               {
                  _loc1_.id = "effectsList";
                  if(_loc3_)
                  {
                  }
                  addr71:
                  this.effectsList = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr71);
            }
            §§goto(addr87);
         }
         BindingManager.executeBindings(this,"effectsList",this.effectsList);
         addr87:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.generator = ArchitectImageValueItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Academy_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "featureInfoButton";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.right = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.top = -10;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.addEventListener("click",this.__effectFeatureButton_click);
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr100);
            }
            _loc1_.id = "effectFeatureButton";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr90);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr90:
            this.effectFeatureButton = _loc1_;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr100);
         }
         addr100:
         BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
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
      
      public function ___ArchitectTemplate_Academy_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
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
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._597326554buildNowButton = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1364013995center = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"constructionStepsComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._1976000313constructionStepsComponent = param1;
         if(_loc3_)
         {
            §§goto(addr53);
         }
         addr72:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1253508016costComponent = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1768900535effectFeatureButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr62);
         }
         this._1768900535effectFeatureButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
         addr62:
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._490397341effectsGroup = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsGroup",_loc2_,param1));
            }
         }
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1961361873effectsHeader = param1;
                  if(_loc4_ || _loc3_)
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsList",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1678527680effectsList = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_ || Boolean(_loc2_))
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionFeatureButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._188635812restrictionFeatureButton = param1;
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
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
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGfx",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._294445069restrictionGfx = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr68:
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._505777645restrictionGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1516951929restrictionHeader = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionHeader",_loc2_,param1));
         addr73:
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
               if(!_loc4_)
               {
                  this._538066039restrictionName = param1;
                  if(_loc4_ && _loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
         addr67:
      }
   }
}

