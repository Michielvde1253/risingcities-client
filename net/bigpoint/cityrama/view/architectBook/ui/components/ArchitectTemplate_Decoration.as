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
   
   public class ArchitectTemplate_Decoration extends Group
   {
      public static const NAME:String = "ArchitectTemplate_Decoration";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "ArchitectTemplate_Decoration";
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
      
      public function ArchitectTemplate_Decoration()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
                  this.percentWidth = 100;
                  if(_loc1_)
                  {
                     this.percentHeight = 100;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               addr85:
               this.addEventListener("creationComplete",this.___ArchitectTemplate_Decoration_Group1_creationComplete);
            }
            this.mxmlContent = [this._ArchitectTemplate_Decoration_HGroup1_c(),this._ArchitectTemplate_Decoration_Group2_c(),this._ArchitectTemplate_Decoration_VGroup3_c(),this._ArchitectTemplate_Decoration_VGroup4_c()];
            if(_loc1_ || _loc1_)
            {
               §§goto(addr85);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr37);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc2_))
            {
               addr37:
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            this.effectsHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
            if(_loc4_)
            {
               §§push(this.buildNowButton);
               if(_loc4_ || _loc3_)
               {
                  §§pop().label = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildNow");
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               §§pop().addEventListener(MouseEvent.CLICK,this.handleBuildClick);
               if(_loc4_ || _loc3_)
               {
                  this.restrictionFeatureButton.visible = this.restrictionFeatureButton.includeInLayout = false;
                  addr71:
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr100);
            }
            this.setupCenter();
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr100);
            }
            addr100:
            this.updateAll();
            return;
         }
         this.restrictionHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buildableLand");
         if(!_loc3_)
         {
            §§goto(addr59);
            §§push(this.buildNowButton);
         }
         §§goto(addr71);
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
         if(_loc3_ || Boolean(this))
         {
            dispatchEvent(new Event("buildNow"));
         }
      }
      
      private function handleRestrictionFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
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
            if(_loc3_)
            {
               this._veryData = param1;
               if(!(_loc2_ && Boolean(param1)))
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      private function updateAll() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            addr337:
            §§push(this.flavorText);
            §§push(LocaUtils);
            §§push("rcl.playfielditems.shortdescription");
            §§push("rcl.playfielditems.shortdescription.");
            if(!_loc3_)
            {
               §§push(§§pop() + this._data.configObj.localeId);
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(!(_loc3_ && _loc3_))
            {
               §§push(this._veryData.buildableLandVO.visualName);
               if(!_loc3_)
               {
                  if(§§pop() != "")
                  {
                     if(_loc2_)
                     {
                        §§push(this.restrictionGfx);
                        if(_loc2_ || _loc1_)
                        {
                           addr114:
                           §§push(this._veryData);
                           if(_loc2_ || _loc2_)
                           {
                              §§push(§§pop().buildableLandVO);
                              if(!_loc3_)
                              {
                                 addr116:
                                 §§push(§§pop().visualLibName);
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    addr194:
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§push(this.restrictionGfx);
                                       if(!_loc3_)
                                       {
                                          §§push(this._veryData);
                                          if(_loc2_)
                                          {
                                             §§push(§§pop().buildableLandVO);
                                             if(_loc2_ || _loc3_)
                                             {
                                                §§push(§§pop().visualName);
                                                if(_loc2_)
                                                {
                                                   §§pop().dynaBmpSourceName = §§pop();
                                                   if(!_loc3_)
                                                   {
                                                      §§push(this.restrictionGfx);
                                                   }
                                                }
                                             }
                                          }
                                       }
                                    }
                                    §§push(this._data);
                                    if(_loc2_ || _loc3_)
                                    {
                                       §§push(§§pop().state);
                                       if(_loc2_ || _loc3_)
                                       {
                                          §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                          if(_loc2_ || _loc3_)
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc2_)
                                             {
                                                if(!§§pop())
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§pop();
                                                      addr324:
                                                      if(!_loc3_)
                                                      {
                                                         §§push(this._data);
                                                      }
                                                      this.effectsList.dataProvider = this._veryData.consequenceVOList;
                                                      if(_loc3_ && _loc3_)
                                                      {
                                                      }
                                                      §§goto(addr339);
                                                   }
                                                }
                                             }
                                             addr250:
                                             if(§§pop())
                                             {
                                                if(_loc2_)
                                                {
                                                   §§push(this.costComponent);
                                                   if(!_loc3_)
                                                   {
                                                      §§push("noCosts");
                                                      if(!(_loc3_ && _loc1_))
                                                      {
                                                         §§pop().currentState = §§pop();
                                                         if(_loc3_ && _loc1_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr339);
                                                   }
                                                   else
                                                   {
                                                      addr295:
                                                      §§push("hasCosts");
                                                   }
                                                   §§pop().currentState = §§pop();
                                                   if(_loc2_ || _loc3_)
                                                   {
                                                      §§push(this.costComponent);
                                                   }
                                                   addr339:
                                                   return;
                                                }
                                                addr285:
                                                §§goto(addr324);
                                             }
                                             else
                                             {
                                                §§push(this.costComponent);
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   §§goto(addr295);
                                                }
                                             }
                                             §§pop().setData(this._veryData.costVOList);
                                             if(_loc2_ || _loc1_)
                                             {
                                                §§goto(addr324);
                                             }
                                          }
                                          addr249:
                                          §§goto(addr250);
                                          §§push(§§pop() == §§pop());
                                       }
                                    }
                                    §§push(§§pop().state);
                                 }
                                 §§pop().toolTip = §§pop();
                                 if(!_loc3_)
                                 {
                                    this.restrictionName.text = this._veryData.buildableLandVO.descriptionText;
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       addr199:
                                       §§push(this.restrictionGroup);
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(this.restrictionGroup);
                                          if(_loc2_)
                                          {
                                             §§push(true);
                                             if(_loc2_ || _loc2_)
                                             {
                                                addr202:
                                                §§push(§§pop());
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   var _loc1_:* = §§pop();
                                                   if(_loc2_ || _loc3_)
                                                   {
                                                      §§pop().includeInLayout = §§pop();
                                                      if(!_loc3_)
                                                      {
                                                         §§push(_loc1_);
                                                         if(!(_loc3_ && Boolean(this)))
                                                         {
                                                            if(_loc2_)
                                                            {
                                                               §§pop().visible = §§pop();
                                                               if(_loc2_)
                                                               {
                                                                  §§goto(addr194);
                                                               }
                                                            }
                                                            §§goto(addr285);
                                                         }
                                                         addr205:
                                                         §§pop().visible = §§pop();
                                                         if(!_loc3_)
                                                         {
                                                            §§goto(addr194);
                                                         }
                                                         §§goto(addr285);
                                                      }
                                                      addr204:
                                                      §§goto(addr205);
                                                   }
                                                   addr203:
                                                   §§goto(addr204);
                                                   §§push(_loc1_);
                                                }
                                                §§pop().includeInLayout = §§pop();
                                                §§goto(addr203);
                                             }
                                             addr201:
                                             _loc1_ = §§pop();
                                             §§goto(addr202);
                                          }
                                          addr200:
                                          §§goto(addr201);
                                          §§push(§§pop());
                                       }
                                       §§goto(addr200);
                                       §§push(false);
                                    }
                                 }
                                 §§goto(addr324);
                              }
                              addr115:
                              §§goto(addr116);
                              §§push(§§pop().toolTip);
                           }
                           §§goto(addr115);
                           §§push(§§pop().buildableLandVO);
                        }
                        §§goto(addr114);
                        §§push(this._veryData);
                     }
                  }
                  else
                  {
                     §§push(this.restrictionGroup);
                  }
                  §§goto(addr199);
                  §§push(this.restrictionGroup);
               }
               §§goto(addr249);
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
            }
            this.setTooltips();
            §§goto(addr324);
         }
         §§push(this.costComponent);
         if(!(_loc3_ && _loc1_))
         {
            §§pop().invalidateProperties();
            if(!_loc3_)
            {
               §§goto(addr285);
            }
            §§goto(addr324);
         }
         else
         {
            §§goto(addr250);
         }
      }
      
      public function setSubData(param1:VerifiedBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._veryData = param1;
            if(_loc3_)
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
         if(_loc4_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight"));
         if(!(_loc3_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!(_loc3_ && _loc3_))
         {
            §§push(this.center);
            if(_loc4_)
            {
               §§push("tooltipLeftScroll");
               if(_loc4_)
               {
                  §§push(_loc1_);
                  if(_loc4_ || _loc2_)
                  {
                     §§pop().setStyle(§§pop(),§§pop());
                     §§goto(addr74);
                  }
                  addr64:
                  §§pop().setStyle(§§pop(),§§pop());
                  if(!_loc3_)
                  {
                     addr74:
                     if(!_loc3_)
                     {
                        §§push(this.center);
                     }
                     this.buildNowButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.placeButton");
                     if(!_loc3_)
                     {
                        §§push(this._data);
                        if(_loc4_)
                        {
                           §§push(§§pop().permissionBuyable);
                           if(_loc4_ || _loc1_)
                           {
                              §§push(§§pop());
                              if(_loc3_ && Boolean(this))
                              {
                              }
                              addr121:
                              if(§§pop())
                              {
                                 if(_loc3_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr152);
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 §§pop();
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§push(this._data);
                                 }
                              }
                           }
                           §§goto(addr121);
                        }
                        §§push(§§pop().locked);
                        if(_loc4_)
                        {
                           §§push(!§§pop());
                        }
                        §§goto(addr121);
                     }
                     this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.effects");
                     if(_loc3_)
                     {
                     }
                     §§goto(addr152);
                  }
               }
               addr63:
               §§goto(addr64);
               §§push(_loc2_);
            }
            §§goto(addr63);
            §§push("tooltipRightScroll");
         }
         this.restrictionFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.feature.restrictions");
         addr152:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(_loc1_)
            {
               this.setupCenter();
               if(_loc2_)
               {
               }
               §§goto(addr29);
            }
         }
         this.setTooltips();
         if(!_loc2_)
         {
            this.updateAll();
         }
         addr29:
      }
      
      private function setupCenter() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(this._data);
            if(_loc4_)
            {
               §§push(§§pop().state);
               if(_loc4_ || _loc1_)
               {
                  §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                  if(_loc4_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        addr55:
                        §§push(this.buildNowButton);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.capital"));
                           if(!(_loc3_ && _loc3_))
                           {
                              §§pop().label = §§pop();
                              if(!_loc3_)
                              {
                                 addr78:
                                 §§push(this.buildNowButton);
                                 if(!_loc3_)
                                 {
                                    addr82:
                                    §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.place.tooltip"));
                                    if(_loc4_ || _loc2_)
                                    {
                                       §§pop().toolTip = §§pop();
                                       addr320:
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(this.buildNowButton);
                                          if(!_loc3_)
                                          {
                                             §§push("button_icon_build");
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§pop().imageNameLeft = §§pop();
                                                if(!_loc3_)
                                                {
                                                   §§push(this.buildNowButton);
                                                   if(_loc4_ || Boolean(this))
                                                   {
                                                      §§push("gui_popups_paperPopup");
                                                      if(_loc4_)
                                                      {
                                                         §§pop().libNameLeft = §§pop();
                                                         if(_loc4_)
                                                         {
                                                            §§push(this.buildNowButton);
                                                            if(!(_loc3_ && _loc3_))
                                                            {
                                                               §§push(this.buildNowButton);
                                                               if(!_loc3_)
                                                               {
                                                                  §§push("");
                                                                  if(!_loc3_)
                                                                  {
                                                                     addr261:
                                                                     §§push(§§pop());
                                                                     if(_loc4_ || _loc2_)
                                                                     {
                                                                        var _loc2_:* = §§pop();
                                                                        if(_loc4_ || _loc1_)
                                                                        {
                                                                           §§pop().libNameRight = §§pop();
                                                                           if(_loc4_ || Boolean(this))
                                                                           {
                                                                              addr355:
                                                                              §§push(_loc2_);
                                                                              if(!(_loc3_ && _loc1_))
                                                                              {
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    §§pop().imageNameRight = §§pop();
                                                                                    if(!_loc4_)
                                                                                    {
                                                                                       addr377:
                                                                                       §§push(this.buildNowButton);
                                                                                       if(_loc4_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    addr427:
                                                                                    §§push(this.buildNowButton);
                                                                                    if(_loc3_)
                                                                                    {
                                                                                    }
                                                                                    addr507:
                                                                                    §§push(Boolean(§§pop().enabled));
                                                                                    if(_loc4_)
                                                                                    {
                                                                                       addr512:
                                                                                       if(§§pop())
                                                                                       {
                                                                                          if(_loc4_)
                                                                                          {
                                                                                             addr515:
                                                                                             §§pop();
                                                                                          }
                                                                                          addr524:
                                                                                          §§push(!§§pop());
                                                                                       }
                                                                                    }
                                                                                    §§pop().showPlus = §§pop();
                                                                                 }
                                                                                 addr505:
                                                                                 §§goto(addr507);
                                                                                 §§push(this.buildNowButton);
                                                                              }
                                                                              §§pop().toolTip = §§pop();
                                                                              if(_loc3_ && _loc2_)
                                                                              {
                                                                                 §§goto(addr377);
                                                                              }
                                                                              else
                                                                              {
                                                                                 addr363:
                                                                              }
                                                                              §§goto(addr427);
                                                                           }
                                                                           addr263:
                                                                           if(_loc3_ && _loc3_)
                                                                           {
                                                                           }
                                                                           §§goto(addr355);
                                                                        }
                                                                        addr262:
                                                                        §§goto(addr263);
                                                                        §§push(_loc2_);
                                                                     }
                                                                     §§pop().libNameLeft = §§pop();
                                                                     §§goto(addr262);
                                                                  }
                                                                  else
                                                                  {
                                                                     addr259:
                                                                     §§push(§§pop());
                                                                  }
                                                                  _loc2_ = §§pop();
                                                                  §§goto(addr261);
                                                               }
                                                               addr431:
                                                               §§push(Boolean(§§pop().enabled));
                                                               if(_loc4_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc4_)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(!(_loc3_ && _loc1_))
                                                                        {
                                                                           §§pop();
                                                                           if(!_loc3_)
                                                                           {
                                                                              addr449:
                                                                              §§push(this._data);
                                                                              if(!_loc3_)
                                                                              {
                                                                                 §§push(§§pop().locked);
                                                                                 if(_loc4_ || _loc1_)
                                                                                 {
                                                                                    §§push(!§§pop());
                                                                                    if(_loc3_ && _loc1_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr524);
                                                                              }
                                                                              addr518:
                                                                              §§push(§§pop().state == BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                                                              if(!_loc3_)
                                                                              {
                                                                                 §§goto(addr524);
                                                                              }
                                                                           }
                                                                           addr481:
                                                                           §§push(this._data);
                                                                           if(_loc4_)
                                                                           {
                                                                              §§push(§§pop().userCanAfford);
                                                                              if(_loc3_)
                                                                              {
                                                                              }
                                                                              §§goto(addr515);
                                                                           }
                                                                           §§goto(addr518);
                                                                        }
                                                                        §§goto(addr427);
                                                                     }
                                                                     §§pop().enabled = §§pop();
                                                                     if(!_loc3_)
                                                                     {
                                                                        addr472:
                                                                        §§push(this.buildNowButton);
                                                                        if(_loc4_ || Boolean(this))
                                                                        {
                                                                           §§goto(addr481);
                                                                        }
                                                                        §§goto(addr505);
                                                                     }
                                                                  }
                                                                  §§goto(addr512);
                                                               }
                                                               §§push(!§§pop());
                                                               if(_loc4_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!_loc3_)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc4_)
                                                                        {
                                                                           addr497:
                                                                           §§pop();
                                                                           if(!(_loc3_ && _loc1_))
                                                                           {
                                                                              §§goto(addr505);
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr512);
                                                               }
                                                               §§goto(addr515);
                                                            }
                                                            addr381:
                                                            §§push("layer_cc_icon");
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr237:
                                                         §§pop().libNameRight = §§pop();
                                                         if(!(_loc3_ && _loc2_))
                                                         {
                                                            §§push(this.buildNowButton);
                                                            if(_loc4_ || _loc2_)
                                                            {
                                                               §§push(this.buildNowButton);
                                                               if(_loc4_)
                                                               {
                                                                  §§goto(addr259);
                                                                  §§push("");
                                                               }
                                                               §§goto(addr431);
                                                            }
                                                            §§goto(addr481);
                                                         }
                                                      }
                                                   }
                                                   addr344:
                                                   §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buyPermission.tooltip"));
                                                   if(!(_loc3_ && _loc2_))
                                                   {
                                                      §§goto(addr355);
                                                   }
                                                   addr420:
                                                   §§pop().toolTip = §§pop();
                                                   if(_loc4_)
                                                   {
                                                   }
                                                }
                                                var _loc1_:CenterItemDataVo = new CenterItemDataVo();
                                                §§goto(addr526);
                                             }
                                             addr382:
                                             §§pop().imageNameRight = §§pop();
                                             if(_loc4_)
                                             {
                                                §§push(this.buildNowButton);
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   §§push(false);
                                                   if(!(_loc3_ && Boolean(_loc1_)))
                                                   {
                                                      §§pop().showSparkle = §§pop();
                                                      if(!(_loc3_ && Boolean(_loc1_)))
                                                      {
                                                         §§push(this.buildNowButton);
                                                         if(!_loc3_)
                                                         {
                                                            §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.button.buy.tooltip"));
                                                            if(!_loc3_)
                                                            {
                                                               §§goto(addr420);
                                                            }
                                                            §§goto(addr518);
                                                         }
                                                         §§goto(addr505);
                                                      }
                                                   }
                                                   §§goto(addr427);
                                                }
                                             }
                                             §§goto(addr472);
                                          }
                                          addr516:
                                          §§goto(addr518);
                                          §§push(this._data);
                                       }
                                       §§push(this.buildNowButton);
                                       if(!_loc3_)
                                       {
                                          §§push(true);
                                          if(_loc4_)
                                          {
                                             §§pop().showSparkle = §§pop();
                                             if(_loc4_ || Boolean(_loc1_))
                                             {
                                                addr335:
                                                §§push(this.buildNowButton);
                                                if(_loc4_ || _loc3_)
                                                {
                                                   §§goto(addr344);
                                                }
                                                §§goto(addr505);
                                             }
                                          }
                                          §§goto(addr497);
                                       }
                                       §§goto(addr449);
                                    }
                                 }
                                 addr309:
                                 §§push("dd_button_icon");
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr382);
                              }
                              addr423:
                              §§push(this.buildNowButton);
                              if(_loc4_)
                              {
                                 §§goto(addr427);
                              }
                              §§goto(addr505);
                           }
                           §§pop().imageNameLeft = §§pop();
                           if(_loc4_)
                           {
                              §§push(this._data);
                              if(_loc4_)
                              {
                              }
                              addr366:
                              §§push(§§pop().state);
                           }
                           §§goto(addr335);
                        }
                        addr312:
                        §§pop().imageNameRight = §§pop();
                        if(_loc4_ || _loc2_)
                        {
                           §§goto(addr320);
                        }
                        §§goto(addr363);
                     }
                     else
                     {
                        §§push(this.buildNowButton);
                        if(_loc4_)
                        {
                           §§push(true);
                           if(_loc4_ || _loc3_)
                           {
                              §§pop().enabled = §§pop();
                              if(_loc4_ || _loc3_)
                              {
                                 §§push(this.buildNowButton);
                                 if(!_loc3_)
                                 {
                                    §§push(LocaUtils.getThousendSeperatedNumber(this._data.price));
                                    if(_loc4_ || _loc3_)
                                    {
                                       §§pop().label = §§pop();
                                       if(_loc4_ || _loc2_)
                                       {
                                          §§push(this.buildNowButton);
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr449);
                                       }
                                       §§goto(addr423);
                                    }
                                    §§goto(addr449);
                                 }
                                 §§goto(addr516);
                              }
                              §§goto(addr335);
                           }
                           §§goto(addr515);
                        }
                     }
                     §§push("gui_resources_icons");
                     if(_loc4_)
                     {
                        §§goto(addr237);
                     }
                     §§goto(addr312);
                  }
                  addr369:
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr377);
                     }
                  }
                  §§goto(addr423);
               }
               addr367:
               §§goto(addr369);
               §§push(BlueprintVo.STATE_PERMISSION_AVAILABLE);
            }
            §§push(§§pop().state);
            if(_loc4_)
            {
               §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
               if(!_loc3_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§push(this.buildNowButton);
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§goto(addr309);
                        }
                        §§goto(addr381);
                     }
                     addr526:
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.blueprintVO = this._data;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           this.center.data = _loc1_;
                        }
                     }
                     return;
                  }
                  §§goto(addr366);
                  §§push(this._data);
                  §§goto(addr423);
               }
               §§goto(addr369);
            }
            §§goto(addr367);
         }
         §§push(this.buildNowButton);
         if(_loc4_ || _loc2_)
         {
            §§push(true);
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§pop().enabled = §§pop();
               if(_loc4_)
               {
                  §§goto(addr55);
               }
               §§goto(addr78);
            }
            §§goto(addr512);
         }
         §§goto(addr82);
      }
      
      private function _ArchitectTemplate_Decoration_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 25;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr91);
               }
               §§goto(addr81);
            }
            §§goto(addr57);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || _loc3_)
         {
            addr57:
            _loc1_.top = -9;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_LocaLabel1_i()];
               addr62:
               if(!(_loc2_ && _loc2_))
               {
                  addr81:
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr91);
                     }
                  }
               }
               §§goto(addr91);
            }
            addr91:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr62);
      }
      
      private function _ArchitectTemplate_Decoration_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxWidth = 690;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_)
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc2_)
                  {
                     _loc1_.id = "flavorText";
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr83:
                     this.flavorText = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  addr73:
                  _loc1_.document = this;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr83);
                  }
               }
               §§goto(addr94);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr73);
               }
            }
            §§goto(addr83);
         }
         BindingManager.executeBindings(this,"flavorText",this.flavorText);
         addr94:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 240;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 300;
               if(!_loc2_)
               {
                  _loc1_.left = 4;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr84);
               }
               addr71:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr84);
            }
            _loc1_.document = this;
            §§goto(addr84);
         }
         _loc1_.bottom = 10;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_VGroup1_c()];
            if(_loc3_)
            {
               §§goto(addr71);
            }
         }
         addr84:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr73);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_Group3_c(),this._ArchitectTemplate_Decoration_StickyNoteComponent1_i()];
            if(_loc3_ || Boolean(this))
            {
               addr73:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr78);
                  }
               }
            }
            §§goto(addr78);
         }
         addr78:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr55);
         }
         _loc1_.height = 155;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_BuildingCostComponent1_i()];
            if(!_loc3_)
            {
               §§goto(addr55);
            }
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
         §§goto(addr65);
      }
      
      private function _ArchitectTemplate_Decoration_BuildingCostComponent1_i() : BuildingCostComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildingCostComponent = new BuildingCostComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.height = 115;
         if(_loc2_)
         {
            _loc1_.id = "costComponent";
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr51);
            }
            §§goto(addr78);
         }
         addr51:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr78:
               BindingManager.executeBindings(this,"costComponent",this.costComponent);
            }
            §§goto(addr84);
         }
         this.costComponent = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr78);
         }
         addr84:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 126;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr50:
               _loc1_.tapeRight = true;
               if(!_loc2_)
               {
                  _loc1_.visible = false;
                  if(!_loc2_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Decoration_Array6_c);
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "restrictionGroup";
                     if(!(_loc2_ && _loc3_))
                     {
                        if(!_loc1_.document)
                        {
                           if(!(_loc2_ && Boolean(_loc1_)))
                           {
                              _loc1_.document = this;
                              if(_loc2_ && Boolean(_loc1_))
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr133);
               }
               §§goto(addr127);
            }
            §§goto(addr122);
         }
         _loc1_.tapeLeft = true;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr50);
         }
         addr122:
         this.restrictionGroup = _loc1_;
         if(!_loc2_)
         {
            addr127:
            BindingManager.executeBindings(this,"restrictionGroup",this.restrictionGroup);
            §§goto(addr133);
         }
         addr133:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_Array6_c() : Array
      {
         return [this._ArchitectTemplate_Decoration_DynamicImageButton1_i(),this._ArchitectTemplate_Decoration_VGroup2_c()];
      }
      
      private function _ArchitectTemplate_Decoration_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_)
            {
               _loc1_.right = 8;
               if(_loc3_)
               {
                  _loc1_.top = -10;
                  if(_loc3_)
                  {
                  }
                  addr96:
                  BindingManager.executeBindings(this,"restrictionFeatureButton",this.restrictionFeatureButton);
               }
            }
            §§goto(addr102);
         }
         _loc1_.addEventListener("click",this.__restrictionFeatureButton_click);
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "restrictionFeatureButton";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr102);
                  }
               }
            }
            §§goto(addr96);
         }
         this.restrictionFeatureButton = _loc1_;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr96);
         }
         addr102:
         return _loc1_;
      }
      
      public function __restrictionFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.handleRestrictionFeatureClick();
         }
      }
      
      private function _ArchitectTemplate_Decoration_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.top = 9;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_PostitHeaderComponent1_i(),this._ArchitectTemplate_Decoration_HGroup2_c()];
            if(_loc3_)
            {
               §§goto(addr58);
            }
            §§goto(addr68);
         }
         addr58:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr68:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!_loc2_)
         {
            _loc1_.id = "restrictionHeader";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr65);
               }
               this.restrictionHeader = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
         }
         BindingManager.executeBindings(this,"restrictionHeader",this.restrictionHeader);
         addr65:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalAlign = "left";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_BriskImageDynaLib1_i(),this._ArchitectTemplate_Decoration_LocaLabel2_i()];
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr78:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr78);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "restriction_icon_farmland";
               if(!_loc2_)
               {
                  _loc1_.id = "restrictionGfx";
                  if(!(_loc2_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr74:
                     this.restrictionGfx = _loc1_;
                     if(_loc3_ || Boolean(this))
                     {
                        BindingManager.executeBindings(this,"restrictionGfx",this.restrictionGfx);
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr74);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "restrictionName";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr85);
                  }
                  addr74:
                  this.restrictionName = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr85);
               }
               BindingManager.executeBindings(this,"restrictionName",this.restrictionName);
               §§goto(addr85);
            }
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr74);
         }
         addr85:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.left = 240;
            if(!_loc3_)
            {
               _loc1_.right = 220;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.height = 300;
                  if(!_loc3_)
                  {
                     _loc1_.bottom = 15;
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.verticalAlign = "top";
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                     addr76:
                     _loc1_.gap = 15;
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_DetailsCenterComponent1_i(),this._ArchitectTemplate_Decoration_MultistateButton1_i()];
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     _loc1_.document = this;
                  }
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr76);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr76);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_DetailsCenterComponent1_i() : DetailsCenterComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DetailsCenterComponent = new DetailsCenterComponent();
         if(_loc2_)
         {
            _loc1_.id = "center";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr68:
                     BindingManager.executeBindings(this,"center",this.center);
                  }
               }
               this.center = _loc1_;
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr68);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 204;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.imageNameLeft = "button_icon_build";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.libNameLeft = "gui_popups_paperPopup";
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr90);
         }
         _loc1_.id = "buildNowButton";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            this.buildNowButton = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"buildNowButton",this.buildNowButton);
         addr90:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 220;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.right = -4;
                  if(!_loc3_)
                  {
                     _loc1_.top = 0;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_StickyNoteComponent2_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 150;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.tapeTop = true;
                  if(_loc3_)
                  {
                  }
                  addr81:
                  _loc1_.document = this;
               }
               addr63:
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ArchitectTemplate_Decoration_Array11_c);
               if(_loc2_ || _loc3_)
               {
                  addr76:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr81);
            }
            return _loc1_;
         }
         _loc1_.right = 15;
         if(!_loc3_)
         {
            §§goto(addr63);
         }
         §§goto(addr76);
      }
      
      private function _ArchitectTemplate_Decoration_Array11_c() : Array
      {
         return [this._ArchitectTemplate_Decoration_VGroup5_i(),this._ArchitectTemplate_Decoration_DynamicImageButton2_i()];
      }
      
      private function _ArchitectTemplate_Decoration_VGroup5_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr98);
         }
         _loc1_.paddingTop = 5;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_PostitHeaderComponent2_i(),this._ArchitectTemplate_Decoration_HGroup3_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "effectsGroup";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  addr87:
                  this.effectsGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr98);
            }
            BindingManager.executeBindings(this,"effectsGroup",this.effectsGroup);
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr87);
         }
         addr98:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_PostitHeaderComponent2_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "effectsHeader";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr79);
                  }
               }
            }
            this.effectsHeader = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"effectsHeader",this.effectsHeader);
         addr79:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.paddingTop = 10;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ArchitectTemplate_Decoration_List1_i()];
                     if(_loc2_ || _loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr83);
                  }
               }
            }
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _ArchitectTemplate_Decoration_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.itemRenderer = this._ArchitectTemplate_Decoration_ClassFactory1_c();
            if(_loc2_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.setStyle("skinClass",ArchitectImageValueSkin);
         if(!_loc2_)
         {
            _loc1_.id = "effectsList";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
            addr81:
            this.effectsList = _loc1_;
            if(_loc3_)
            {
               addr86:
               BindingManager.executeBindings(this,"effectsList",this.effectsList);
            }
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _ArchitectTemplate_Decoration_ClassFactory1_c() : ClassFactory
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
      
      private function _ArchitectTemplate_Decoration_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.right = 0;
               if(!_loc2_)
               {
                  _loc1_.top = -10;
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("click",this.__effectFeatureButton_click);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.id = "effectFeatureButton";
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr96);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr96);
               }
            }
            BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
            §§goto(addr96);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr96);
         }
         addr96:
         this.effectFeatureButton = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      public function __effectFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleEffectFeatureClick();
         }
      }
      
      public function ___ArchitectTemplate_Decoration_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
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
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._597326554buildNowButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildNowButton",_loc2_,param1));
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
      public function get center() : DetailsCenterComponent
      {
         return this._1364013995center;
      }
      
      public function set center(param1:DetailsCenterComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1364013995center;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1364013995center = param1;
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"center",_loc2_,param1));
         addr67:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr67);
         }
         this._1253508016costComponent = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costComponent",_loc2_,param1));
               }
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1768900535effectFeatureButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._1768900535effectFeatureButton = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
         addr72:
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
               if(_loc4_ || _loc3_)
               {
                  this._490397341effectsGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1961361873effectsHeader;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1961361873effectsHeader = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsHeader",_loc2_,param1));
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsList",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1678527680effectsList = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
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
               if(_loc4_)
               {
                  this._1684755691flavorText = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr60);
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._188635812restrictionFeatureButton;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._188635812restrictionFeatureButton = param1;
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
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
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr64);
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1516951929restrictionHeader;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1516951929restrictionHeader = param1;
                  if(_loc3_ || Boolean(param1))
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
               if(_loc4_ || Boolean(this))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restrictionName",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._538066039restrictionName = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
   }
}

